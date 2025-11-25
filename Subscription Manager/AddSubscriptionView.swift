import SwiftUI
import SwiftData

struct AddSubscriptionView: View {
    // Veritabanına erişmek için gerekli context
    @Environment(\.modelContext) var context
    // Pencereyi kapatmak için
    @Environment(\.dismiss) var dismiss
    
    @State private var name = ""
    @State private var price = 0.0
    @State private var renewalDate = Date()
    @State private var icon = "📱"
    
    let icons = ["📱", "💻", "🎵", "📺", "🎮", "🍕", "🏋️"]

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Abonelik Bilgileri")) {
                    TextField("Abonelik Adı (örn. Spotify)", text: $name)
                    
                    HStack {
                        Text("₺")
                        TextField("Aylık Ücret", value: $price, format: .number)
                            .keyboardType(.decimalPad)
                    }
                }
                
                Section(header: Text("İkon Seç")) {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack {
                            ForEach(icons, id: \.self) { item in
                                Text(item)
                                    .font(.largeTitle)
                                    .padding(5)
                                    .background(icon == item ? Color.blue.opacity(0.2) : Color.clear)
                                    .cornerRadius(10)
                                    .onTapGesture {
                                        icon = item
                                    }
                            }
                        }
                    }
                }
                
                Section(header: Text("Yenilenme Tarihi")) {
                    DatePicker("Tarih", selection: $renewalDate, displayedComponents: .date)
                }
            }
            .navigationTitle("Yeni Ekle")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("İptal") { dismiss() }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Kaydet") {
                        // 1. Yeni objeyi oluştur
                        let newSub = Subscription(name: name, price: price, renewalDate: renewalDate, icon: icon)
                        // 2. Veritabanına ekle
                        context.insert(newSub)
                        // 3. Pencereyi kapat (SwiftData otomatik kaydeder)
                        dismiss()
                    }
                    // İsim veya fiyat boşsa kaydet butonu pasif olsun
                    .disabled(name.isEmpty || price == 0)
                }
            }
        }
    }
}
