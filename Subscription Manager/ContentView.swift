import SwiftUI
import SwiftData

struct ContentView: View {
    @Query var subscriptions: [Subscription]
    @Environment(\.modelContext) var context
    
    @State private var showingAddSheet = false

    // 1. TOPLAM TUTARI HESAPLAYAN KOD
    // Bu bir "Hesaplanmış Özellik" (Computed Property).
    // Liste her değiştiğinde burası otomatik yeniden çalışır.
    var totalCost: Double {
        // 0'dan başla ve her bir 'sub' (abonelik) için fiyatı ekle
        subscriptions.reduce(0) { $0 + $1.price }
    }

    var body: some View {
        NavigationStack {
            List {
                // 2. LİSTEYİ BİR SECTION İÇİNE ALDIK
                Section {
                    ForEach(subscriptions) { sub in
                        HStack {
                            Text(sub.icon)
                                .font(.title)
                                .padding(8)
                                .background(Color.gray.opacity(0.1))
                                .clipShape(Circle())
                            
                            VStack(alignment: .leading) {
                                Text(sub.name)
                                    .font(.headline)
                                Text(sub.renewalDate.formatted(date: .abbreviated, time: .omitted))
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            
                            Spacer()
                            
                            Text("₺\(String(format: "%.2f", sub.price))")
                                .bold()
                        }
                    }
                    .onDelete(perform: deleteItems)
                } header: {
                    // Bölüm Başlığı (Opsiyonel, istersen silebilirsin)
                    Text("Aktif Abonelikler")
                } footer: {
                    // 3. TOPLAM TUTARI GÖSTEREN KISIM
                    if !subscriptions.isEmpty {
                        HStack {
                            Text("Aylık Toplam:")
                                .fontWeight(.medium)
                            Spacer()
                            // Toplam tutarı virgülden sonra 2 hane olacak şekilde yazdırıyoruz
                            Text("₺\(String(format: "%.2f", totalCost))")
                                .font(.title3)
                                .bold()
                                .foregroundStyle(.blue) // Rengini mavi yaptık dikkat çeksin
                        }
                        .padding(.top, 10)
                    }
                }
            }
            .navigationTitle("Abonelikler")
            .overlay {
                if subscriptions.isEmpty {
                    // Senin düzelttiğin kod burası:
                    ContentUnavailableView("Abonelik Yok", systemImage: "creditcard", description: Text("Harcamalarını takip etmek için + butonuna bas."))
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAddSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                AddSubscriptionView()
            }
        }
    }
    
    func deleteItems(at offsets: IndexSet) {
        for index in offsets {
            let itemToDelete = subscriptions[index]
            context.delete(itemToDelete)
        }
    }
}
