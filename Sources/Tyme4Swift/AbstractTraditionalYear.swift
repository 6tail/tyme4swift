import Foundation

public class AbstractTraditionalYear: AbstractYear {
    public override var monthCount: Int {
        leapMonth < 1 ? 12 : 13
    }
}
