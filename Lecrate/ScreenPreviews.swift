#if DEBUG
import SwiftUI
func demoRecord()->Record {Record(name:"Paper archive",note:"Mark fragile prints on the top shelf.",numbers:recordFields.map{$0.initial})}
@MainActor private func previewStore()->Studio { let s=Studio(file:URL.temporaryDirectory.appending(path:UUID().uuidString+".json"));_=s.save(demoRecord());return s }
#Preview("Record workspace") { let s=previewStore();return NavigationStack{CrateDetail(id:s.ledger.entries[0].id)}.environmentObject(s) }
#Preview("Settings") { NavigationStack{Preferences(t:kt,noun:"crate",action:"Five inventory additions")}.environmentObject(previewStore()) }
#Preview("Achievements") { Milestones(t:kt,noun:"crate",action:"Five inventory additions").environmentObject(previewStore()) }
#Preview("Input form") { EntryEditor("New record","",t:kt,specs:recordFields).environmentObject(previewStore()) }
#endif
