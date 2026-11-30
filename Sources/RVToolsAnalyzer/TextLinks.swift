import Foundation

/// Turns any web address in a line of text into a clickable link. The rest of the text is unchanged.
func linkifiedText(_ string: String) -> AttributedString {
    var attributed = AttributedString(string)
    guard let detector = try? NSDataDetector(types: NSTextCheckingResult.CheckingType.link.rawValue) else { return attributed }
    let whole = NSRange(string.startIndex..., in: string)
    for match in detector.matches(in: string, options: [], range: whole) {
        guard let url = match.url,
              let stringRange = Range(match.range, in: string),
              let range = Range(stringRange, in: attributed) else { continue }
        attributed[range].link = url
    }
    return attributed
}