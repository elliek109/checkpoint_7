import UIKit

class Animal {
    var legs: Int
    
    init(legs: Int) {
        self.legs = max(legs, 0)
    }
}

class Dog: Animal {
    init() {super.init(legs: 4) }
    public func speak() {print("bark") }
}

class Cat: Animal {
    let isTame: Bool
    init(isTame isTameFromInIt: Bool) {
        isTame = isTameFromInIt
        super.init(legs: 4)
    }
    public func speak() {print("meow?")}
}

class Corgi: Dog { override func speak() {
    print("YAP YAP YAP YAP")
}}
class Poodle: Dog { override func speak() {
    print("WOOF")
}}

class Persian: Cat {
    init () {super.init(isTame: true)}
    override func speak() {
        print("yowwwww yowwwwww")
    }
}
class Lion: Cat {
    init () {super.init(isTame: false)}
    override func speak() {
        print("roooooaaarrrr")
    }
}

let larry = Corgi()
let bart = Poodle()
let parmesean = Persian()
let scar = Lion()

print ("Larry is a dog with \(larry.legs) legs. Larry says ")
larry.speak() ; print("\n")
print ("Bart is a dog with \(bart.legs) legs. Bart says ")
bart.speak() ; print("\n")
print ("Parmesean is a " + (parmesean.isTame ? "tame " : "wild ") + "cat with \(parmesean.legs) legs. Curly says ")
parmesean.speak() ; print ("\n")
print ("Scar is a " + (scar.isTame ? "tame " : "wild ") + "cat with \(scar.legs) legs. Scar says")
scar.speak() ; print("\n")
