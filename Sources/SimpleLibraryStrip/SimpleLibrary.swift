// The Swift Programming Language
// https://docs.swift.org/swift-book

open class DemoLibrary {
    var x = 0

    public func PUBLIC() {
        print("THIS IS THE PUBLIC METHOD");
        x += 10
    }

    private func PRIVATE_STATIC_METHOD() {
        print("STATICPRIVATEMETHOD");
    }

    private func PRIVATE_METHOD() {
        print("THIS IS THE PRIVATE METHOD");
        x += 1024
    }

    final public var PUBLIC_PROPERTY: Int {
        get {
            print("PROPERTY PUBLIC");
            PRIVATE_METHOD()
            return x
        }
    }
}

open class SUBCLASSABLE {
    open func OVERRIDE_ME_MAYBE() {
        print ("METHOD_UNUSED_BUT_OVERRIDABLE")
    }
}

public class Library {
    public static let symbol = "This is the Library.symbol from SimpleLibrary"
}
