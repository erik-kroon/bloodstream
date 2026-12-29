// Writes down what is said in a sound file, with macOS's own speech model, which runs on this Mac alone:
//
//   bloodstream-ear FILE.wav en
//
// Each word becomes a line, "FROM<tab>TO<tab>WORD", in seconds. Bloodstream runs it to see where subtitles belong: see `app/matching.blood`.
// Apple hands out that model to Swift only, so this one small program is in Swift, and it does nothing else.
// It ends with 3 when macOS knows no such language, with 4 when its model for it could not be fetched, and with 5 when it could not listen.
import AVFoundation
import Foundation
import Speech

@main struct Ear {
    static func main() async {
        let words = CommandLine.arguments
        guard words.count == 3 else { say("bloodstream-ear FILE.wav LANGUAGE"); exit(2) }
        let file = URL(fileURLWithPath: words[1])
        if let locale = pick(words[2], installed: await SpeechTranscriber.installedLocales, all: await SpeechTranscriber.supportedLocales), SpeechTranscriber.isAvailable {
            let ear = SpeechTranscriber(locale: locale, transcriptionOptions: [], reportingOptions: [], attributeOptions: [.audioTimeRange])
            await listen(file, ear) { for try await r in ear.results { write(r.text) } }
        } else if let locale = pick(words[2], installed: await DictationTranscriber.installedLocales, all: await DictationTranscriber.supportedLocales) {
            // The model for dictation knows some more languages.
            let ear = DictationTranscriber(locale: locale, contentHints: [], transcriptionOptions: [], reportingOptions: [], attributeOptions: [.audioTimeRange])
            await listen(file, ear) { for try await r in ear.results { write(r.text) } }
        } else {
            exit(3)
        }
    }

    /// The model for a language, "en" or "pt-BR": one that is here already before one that has to be fetched, and as this person speaks it.
    static func pick(_ code: String, installed: [Locale], all: [Locale]) -> Locale? {
        let wanted = Locale(identifier: code).language
        // Norwegian is Bokmål there, and "zh" alone says nothing about how it is spoken.
        let name = wanted.languageCode?.identifier == "no" ? "nb" : wanted.languageCode?.identifier
        for some in [installed, all] {
            let fits = some.filter { $0.language.languageCode?.identifier == name }
            for region in [wanted.region, Locale.current.region, Locale.Region(name == "en" ? "US" : (name ?? "").uppercased())] {
                if let region, let one = fits.first(where: { $0.region == region }) { return one }
            }
            if let one = fits.sorted(by: { $0.identifier < $1.identifier }).first { return one }
        }
        return nil
    }

    static func listen(_ url: URL, _ ear: any SpeechModule, _ take: @escaping @Sendable () async throws -> Void) async {
        do {
            // What macOS has already is not fetched again. It does not say so by its status, only by having nothing to fetch.
            if let fetch = try await AssetInventory.assetInstallationRequest(supporting: [ear]) { try await fetch.downloadAndInstall() }
        } catch { say("\(error)"); exit(4) }
        do {
            let sound = try AVAudioFile(forReading: url)
            let analyzer = SpeechAnalyzer(modules: [ear])
            let taking = Task { try await take() }
            if let last = try await analyzer.analyzeSequence(from: sound) { try await analyzer.finalizeAndFinish(through: last) } else { await analyzer.cancelAndFinishNow() }
            try await taking.value
        } catch { say("\(error)"); exit(5) }
    }

    static func write(_ text: AttributedString) {
        for run in text.runs {
            guard let when = run.audioTimeRange else { continue }
            let word = String(text[run.range].characters).split(whereSeparator: \.isWhitespace).joined(separator: " ")
            if !word.isEmpty { print("\(when.start.seconds)\t\(when.end.seconds)\t\(word)") }
        }
    }

    static func say(_ words: String) { FileHandle.standardError.write(Data((words + "\n").utf8)) }
}
