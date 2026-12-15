import Foundation

/// 事件管理器
public class EventManager {
    public static let CHARS: [Character] = Array("0123456789ABCDEFGHIJKLMNOPQRSTU_VWXYZabcdefghijklmnopqrstuvwxyz")
    public static var DATA: String = ""

    static func formatRegex(_ name: String) -> String {
        return "(@[0-9A-Za-z_]{8})(\(name))(?=@|$)"
    }

    public static func remove(_ name: String) {
        guard let regex: NSRegularExpression = try? NSRegularExpression(pattern: formatRegex(NSRegularExpression.escapedPattern(for: name))) else { return }
        let s: NSString = DATA as NSString
        var r: String = ""
        var last: Int = 0
        regex.enumerateMatches(in: DATA, options: [], range: NSRange(location: 0, length: s.length)) { match, _, _ in
            if let match = match {
                let end: Int = match.range.location + match.range.length
                if end == s.length || s.substring(with: NSRange(location: end, length: 1)) == "@" {
                    r += s.substring(with: NSRange(location: last, length: match.range.location - last))
                    last = end
                }
            }
        }
        r += s.substring(from: last)
        DATA = r
    }

    private static func saveOrUpdate(_ name: String, _ data: String) {
        guard let regex: NSRegularExpression = try? NSRegularExpression(pattern: formatRegex(NSRegularExpression.escapedPattern(for: name))) else { return }
        let s: NSString = DATA as NSString
        var r: String = ""
        var last: Int = 0
        var found: Bool = false
        regex.enumerateMatches(in: DATA, options: [], range: NSRange(location: 0, length: s.length)) { match, _, _ in
            if let match = match {
                let end: Int = match.range.location + match.range.length
                if end == s.length || s.substring(with: NSRange(location: end, length: 1)) == "@" {
                    r += s.substring(with: NSRange(location: last, length: match.range.location - last))
                    r += data
                    last = end
                    found = true
                }
            }
        }
        if found {
            r += s.substring(from: last)
            DATA = r
        } else {
            DATA += data
        }
    }

    public static func update(_ name: String, _ event: Event) {
        saveOrUpdate(name, event.data + (event.name.isEmpty ? name : event.name))
    }

    public static func updateData(_ name: String, _ data: String) throws {
        try Event.validate(data)
        saveOrUpdate(name, data)
    }
}
