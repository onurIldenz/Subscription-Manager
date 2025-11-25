import Foundation
import SwiftData

@Model // SwiftData'ya bunun bir veritabanı modeli olduğunu söyler
class Subscription {
    var name: String
    var price: Double
    var renewalDate: Date
    var icon: String // Şimdilik basit bir emoji tutarız
    
    init(name: String, price: Double, renewalDate: Date, icon: String = "📱") {
        self.name = name
        self.price = price
        self.renewalDate = renewalDate
        self.icon = icon
    }
}
