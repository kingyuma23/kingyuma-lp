Write(LP/LP/ContentView.swift)
  ⎿  Added 199 lines, removed 45 lines
        6  //
        7
        8  import SwiftUI
        9 -import SwiftData
        9
       10 +extension Color {
       11 +    static let shinkansenNavy = Color(red: 0.05, green: 0.15,
          +blue: 0.35)
       12 +    static let shinkansenGold = Color(red: 0.85, green: 0.65,
          +blue: 0.20)
       13 +}
       14 +
       15  struct ContentView: View {
       12 -    @Environment(\.modelContext) private var modelContext
       13 -    @Query private var items: [Item]
       16 +    var body: some View {
       17 +        ScrollView(.vertical, showsIndicators: false) {
       18 +            VStack(spacing: 0) {
       19 +                HeroSection()
       20 +                AboutSection()
       21 +                TopicsSection()
       22 +                CTASection()
       23 +                FooterSection()
       24 +            }
       25 +        }
       26 +        .ignoresSafeArea(edges: .top)
       27 +    }
       28 +}
       29
       30 +// MARK: - Hero
       31 +
       32 +struct HeroSection: View {
       33      var body: some View {
       16 -        NavigationViewWrapper {
       17 -            List {
       18 -                ForEach(items) { item in
       19 -                    NavigationLink {
       20 -                        Text("Item at \(item.timestamp, format
          -: Date.FormatStyle(date: .numeric, time: .standard))")
       21 -                    } label: {
       22 -                        Text(item.timestamp, format: Date.Form
          -atStyle(date: .numeric, time: .standard))
       23 -                    }
       34 +        ZStack {
       35 +            LinearGradient(
       36 +                colors: [Color.shinkansenNavy, Color(red: 0.08
          +, green: 0.22, blue: 0.48)],
       37 +                startPoint: .topLeading,
       38 +                endPoint: .bottomTrailing
       39 +            )
       40 +
       41 +            VStack(spacing: 16) {
       42 +                Spacer().frame(height: 80)
       43 +
       44 +                Text("🚄")
       45 +                    .font(.system(size: 64))
       46 +
       47 +                Text("佐久 → 東京")
       48 +                    .font(.system(size: 34, weight: .bold))
       49 +                    .foregroundColor(.white)
       50 +
       51 +                Text("新幹線通勤のリアル")
       52 +                    .font(.system(size: 18, weight: .regular))
       53 +                    .foregroundColor(.white.opacity(0.85))
       54 +
       55 +                Rectangle()
       56 +                    .fill(Color.shinkansenGold)
       57 +                    .frame(width: 56, height: 3)
       58 +                    .padding(.top, 4)
       59 +
       60 +                Text("kingyuma")
       61 +                    .font(.system(size: 15, weight: .regular))
       62 +                    .foregroundColor(.white.opacity(0.65))
       63 +                    .padding(.bottom, 48)
       64 +            }
       65 +            .padding(.horizontal, 24)
       66 +        }
       67 +        .frame(maxWidth: .infinity, minHeight: 380)
       68 +    }
       69 +}
       70 +
       71 +// MARK: - About
       72 +
       73 +struct AboutSection: View {
       74 +    var body: some View {
       75 +        VStack(alignment: .leading, spacing: 20) {
       76 +            SectionHeader(title: "このnoteについて")
       77 +
       78 +            Text("2026年4月から長野県佐久市より東京通勤になっ 
          +たサラリーマンです。移住先としても人気な佐久市から東京までの新
          +幹線通勤のリアルをお届けします。")                            
       79 +                .font(.system(size: 16))
       80 +                .lineSpacing(8)
       81 +                .foregroundColor(.primary)
       82 +
       83 +            HStack(spacing: 10) {
       84 +                InfoBadge(icon: "🏔️ ", label: "長野県佐久市")
       85 +                InfoBadge(icon: "🚄", label: "北陸新幹線")
       86 +                InfoBadge(icon: "🏙️ ", label: "東京勤務")
       87 +            }
       88 +        }
       89 +        .padding(24)
       90 +        .background(Color(UIColor.systemBackground))
       91 +    }
       92 +}
       93 +
       94 +// MARK: - Topics
       95 +
       96 +private let topics: [(emoji: String, title: String, desc: Stri
          +ng)] = [
       97 +    ("🚄", "通勤時間のリアル", "片道約80分の新幹線通勤。時間の
          +使い方から疲労感まで、実体験をそのままお届け。"),             
       98 +    ("🏘️ ", "佐久市での暮らし", "東京から移住して気づいたこと。
          +自然・コスト・子育て環境など移住生活の本音。"),               
       99 +    ("💺", "車窓と日常", "毎日変わる車窓の景色。山と都市を行き
          +来する日々の記録と気づき。"),                                 
      100 +    ("💰", "通勤コストの現実", "新幹線定期代・生活費・移住のト
          +ータルコストをリアルに公開。"),                               
      101 +]
      102 +
      103 +struct TopicsSection: View {
      104 +    var body: some View {
      105 +        VStack(alignment: .leading, spacing: 20) {
      106 +            SectionHeader(title: "書いていること")
      107 +
      108 +            VStack(spacing: 12) {
      109 +                ForEach(topics, id: \.title) { topic in
      110 +                    TopicCard(emoji: topic.emoji, title: topic
          +.title, desc: topic.desc)
      111                  }
       25 -                .onDelete(perform: deleteItems)
      112              }
       27 -#if os(macOS)
       28 -            .navigationSplitViewColumnWidth(min: 180, ideal: 2
          -00)
       29 -#endif
       30 -            .toolbar {
       31 -#if os(iOS)
       32 -                ToolbarItem(placement: .navigationBarTrailing)
          - {
       33 -                    EditButton()
      113 +        }
      114 +        .padding(24)
      115 +        .background(Color(UIColor.secondarySystemBackground))
      116 +    }
      117 +}
      118 +
      119 +// MARK: - CTA
      120 +
      121 +struct CTASection: View {
      122 +    var body: some View {
      123 +        VStack(spacing: 20) {
      124 +            Text("記事を読む")
      125 +                .font(.system(size: 24, weight: .bold))
      126 +
      127 +            Text("新幹線通勤のリアルを、一緒に体験しませんか。
          +")                                                            
      128 +                .font(.system(size: 15))
      129 +                .foregroundColor(.secondary)
      130 +                .multilineTextAlignment(.center)
      131 +
      132 +            Link(destination: URL(string: "https://note.com/ki
          +ngyuma")!) {                                                  
      133 +                HStack(spacing: 8) {
      134 +                    Text("noteで読む")
      135 +                        .font(.system(size: 17, weight: .bold)
          +)
      136 +                    Image(systemName: "arrow.up.right")
      137                  }
       35 -#endif
       36 -                ToolbarItem {
       37 -                    Button(action: addItem) {
       38 -                        Label("Add Item", systemImage: "plus")
       39 -                    }
       40 -                }
      138 +                .foregroundColor(.white)
      139 +                .padding(.horizontal, 40)
      140 +                .padding(.vertical, 16)
      141 +                .background(Color.shinkansenNavy)
      142 +                .cornerRadius(12)
      143              }
      144          }
      145 +        .padding(.horizontal, 24)
      146 +        .padding(.vertical, 52)
      147 +        .frame(maxWidth: .infinity)
      148 +        .background(Color(UIColor.systemBackground))
      149      }
      150 +}
      151
       45 -    private func addItem() {
       46 -        withAnimation {
       47 -            let newItem = Item(timestamp: Date())
       48 -            modelContext.insert(newItem)
      152 +// MARK: - Footer
      153 +
      154 +struct FooterSection: View {
      155 +    var body: some View {
      156 +        VStack(spacing: 6) {
      157 +            Text("kingyuma on note")
      158 +                .font(.system(size: 14))
      159 +                .foregroundColor(.secondary)
      160 +            Text("© 2026 kingyuma")
      161 +                .font(.system(size: 12))
      162 +                .foregroundColor(.secondary.opacity(0.6))
      163          }
      164 +        .padding(.vertical, 24)
      165 +        .frame(maxWidth: .infinity)
      166 +        .background(Color(UIColor.secondarySystemBackground))
      167      }
      168 +}
      169
       52 -    private func deleteItems(offsets: IndexSet) {
       53 -        withAnimation {
       54 -            for index in offsets {
       55 -                modelContext.delete(items[index])
       56 -            }
      170 +// MARK: - Shared Components
      171 +
      172 +struct SectionHeader: View {
      173 +    let title: String
      174 +
      175 +    var body: some View {
      176 +        VStack(alignment: .leading, spacing: 8) {
      177 +            Text(title)
      178 +                .font(.system(size: 22, weight: .bold))
      179 +            Rectangle()
      180 +                .fill(Color.shinkansenNavy)
      181 +                .frame(width: 40, height: 3)
      182          }
      183      }
      184  }
      185
       61 -fileprivate struct NavigationViewWrapper<Content: View>: View
          -{
       62 -    let content: () -> Content
      186 +struct InfoBadge: View {
      187 +    let icon: String
      188 +    let label: String
      189
      190      var body: some View {
       65 -#if os(macOS)
       66 -        NavigationSplitView {
       67 -            content()
       68 -        } detail: {
       69 -            Text("Select an item")
      191 +        HStack(spacing: 5) {
      192 +            Text(icon).font(.system(size: 13))
      193 +            Text(label).font(.system(size: 13, weight: .medium
          +)).foregroundColor(.secondary)
      194          }
       71 -#else
       72 -        content()
       73 -#endif
      195 +        .padding(.horizontal, 12)
      196 +        .padding(.vertical, 6)
      197 +        .background(Color(UIColor.secondarySystemBackground))
      198 +        .cornerRadius(20)
      199      }
      200  }
      201
      202 +struct TopicCard: View {
      203 +    let emoji: String
      204 +    let title: String
      205 +    let desc: String
      206 +
      207 +    var body: some View {
      208 +        HStack(alignment: .top, spacing: 14) {
      209 +            Text(emoji)
      210 +                .font(.system(size: 26))
      211 +                .frame(width: 44, height: 44)
      212 +                .background(Color(UIColor.secondarySystemBackg
          +round))
      213 +                .cornerRadius(10)
      214 +
      215 +            VStack(alignment: .leading, spacing: 4) {
      216 +                Text(title)
      217 +                    .font(.system(size: 16, weight: .semibold)
          +)
      218 +                Text(desc)
      219 +                    .font(.system(size: 14))
      220 +                    .foregroundColor(.secondary)
      221 +                    .lineSpacing(4)
      222 +            }
      223 +
      224 +            Spacer()
      225 +        }
      226 +        .padding(14)
      227 +        .background(Color(UIColor.systemBackground))
      228 +        .cornerRadius(12)
      229 +    }
      230 +}
      231 +
      232  #Preview {
      233      ContentView()
       79 -        .modelContainer(for: Item.self, inMemory: true)
      234  }

⏺ Write(LP/LP/LPApp.swift)
                                                                              
────────────────────────────────────────────────────────────────────────────────
 Overwrite file
 LP/LP/LPApp.swift
╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌╌
   6  //
   7
   8  import SwiftUI
   9 -import SwiftData
   9
  10  @main
  11  struct LPApp: App {
  13 -    var sharedModelContainer: ModelContainer = {
  14 -        let schema = Schema([
  15 -            Item.self,
  16 -        ])
  17 -        let modelConfiguration = ModelConfiguration(schema: schema, isSto
     -redInMemoryOnly: false)
      234  }

⏺ Write(LP/LP/LPApp.swift)
  ⎿  Removed 15 lines
       6  //
       7
       8  import SwiftUI
       9 -import SwiftData
       9
      10  @main
⏺ Write(LP/LP/LPApp.swift)
  ⎿  Removed 15 lines
       6  //
       7
       8  import SwiftUI
       9 -import SwiftData
       9
      10  @main
      11  struct LPApp: App {
      13 -    var sharedModelContainer: ModelContainer = {
      14 -        let schema = Schema([
      15 -            Item.self,
      16 -        ])
      17 -        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
      18 -
      19 -        do {
      20 -            return try ModelContainer(for: schema, configurations: [modelConfiguration])
      21 -        } catch {
      22 -            fatalError("Could not create ModelContainer: \(error)")
      23 -        }
      24 -    }()
      25 -
      12      var body: some Scene {
      13          WindowGroup {
      14              ContentView()
      15          }
      30 -        .modelContainer(sharedModelContainer)
      16      }
      17  }
//
//  ContentView.swift
//  LP
//
//  Created by yuma on 2026/05/06.
//

import SwiftUI

extension Color {
    static let shinkansenNavy = Color(red: 0.05, green: 0.15, blue: 0.35)
    static let shinkansenGold = Color(red: 0.85, green: 0.65, blue: 0.20)
}

struct ContentView: View {
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: 0) {
                HeroSection()
                AboutSection()
                TopicsSection()
                CTASection()
                FooterSection()
            }
        }
        .ignoresSafeArea(edges: .top)
    }
}

// MARK: - Hero

struct HeroSection: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.shinkansenNavy, Color(red: 0.08, green: 0.22, blue: 0.48)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            VStack(spacing: 16) {
                Spacer().frame(height: 80)

                Text("🚄")
                    .font(.system(size: 64))

                Text("佐久 → 東京")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundColor(.white)

                Text("新幹線通勤のリアル")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(.white.opacity(0.85))

                Rectangle()
                    .fill(Color.shinkansenGold)
                    .frame(width: 56, height: 3)
                    .padding(.top, 4)

                Text("kingyuma")
                    .font(.system(size: 15, weight: .regular))
                    .foregroundColor(.white.opacity(0.65))
                    .padding(.bottom, 48)
            }
            .padding(.horizontal, 24)
        }
        .frame(maxWidth: .infinity, minHeight: 380)
    }
}

// MARK: - About

struct AboutSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            SectionHeader(title: "このnoteについて")

            Text("2026年4月から長野県佐久市より東京通勤になったサラリーマンです。移住先としても人気な佐久市から東京までの新幹線通勤のリアルをお届けします。")
                .font(.system(size: 16))
                .lineSpacing(8)
                .foregroundColor(.primary)

            HStack(spacing: 10) {
                InfoBadge(icon: "🏔️", label: "長野県佐久市")
                InfoBadge(icon: "🚄", label: "北陸新幹線")
                InfoBadge(icon: "🏙️", label: "東京勤務")
            }
        }
        .padding(24)
        .background(Color(UIColor.systemBackground))
    }
}

// MARK: - Topics

private let topics: [(emoji: String, title: String, desc: String)] = [
    ("🚄", "通勤時間のリアル", "片道約80分の新幹線通勤。時間の使い方から疲労感まで、実体験をそのままお届け。"),
    ("🏘️", "佐久市での暮らし", "東京から移住して気づいたこと。自然・コスト・子育て環境など移住生活の本音。"),
    ("💺", "車窓と日常", "毎日変わる車窓の景色。山と都市を行き来する日々の記録と気づき。"),
    ("💰", "通勤コストの現実", "新幹線定期代・生活費・移住のトータルコストをリアルに公開。"),
]

struct TopicsSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            SectionHeader(title: "書いていること")

            VStack(spacing: 12) {
                ForEach(topics, id: \.title) { topic in
                    TopicCard(emoji: topic.emoji, title: topic.title, desc: topic.desc)
                }
            }
        }
        .padding(24)
        .background(Color(UIColor.secondarySystemBackground))
    }
}

// MARK: - CTA

struct CTASection: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("記事を読む")
                .font(.system(size: 24, weight: .bold))

            Text("新幹線通勤のリアルを、一緒に体験しませんか。")
                .font(.system(size: 15))
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)

            Link(destination: URL(string: "https://note.com/kingyuma")!) {
                HStack(spacing: 8) {
                    Text("noteで読む")
                        .font(.system(size: 17, weight: .bold))
                    Image(systemName: "arrow.up.right")
                }
                .foregroundColor(.white)
                .padding(.horizontal, 40)
                .padding(.vertical, 16)
                .background(Color.shinkansenNavy)
                .cornerRadius(12)
            }
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 52)
        .frame(maxWidth: .infinity)
        .background(Color(UIColor.systemBackground))
    }
}

// MARK: - Footer

struct FooterSection: View {
    var body: some View {
        VStack(spacing: 6) {
            Text("kingyuma on note")
                .font(.system(size: 14))
                .foregroundColor(.secondary)
            Text("© 2026 kingyuma")
                .font(.system(size: 12))
                .foregroundColor(.secondary.opacity(0.6))
        }
        .padding(.vertical, 24)
        .frame(maxWidth: .infinity)
        .background(Color(UIColor.secondarySystemBackground))
    }
}

// MARK: - Shared Components

struct SectionHeader: View {
    let title: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 22, weight: .bold))
            Rectangle()
                .fill(Color.shinkansenNavy)
                .frame(width: 40, height: 3)
        }
    }
}

struct InfoBadge: View {
    let icon: String
    let label: String

    var body: some View {
        HStack(spacing: 5) {
            Text(icon).font(.system(size: 13))
            Text(label).font(.system(size: 13, weight: .medium)).foregroundColor(.secondary)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .background(Color(UIColor.secondarySystemBackground))
        .cornerRadius(20)
    }
}

struct TopicCard: View {
    let emoji: String
    let title: String
    let desc: String

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            Text(emoji)
                .font(.system(size: 26))
                .frame(width: 44, height: 44)
                .background(Color(UIColor.secondarySystemBackground))
                .cornerRadius(10)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                Text(desc)
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
                    .lineSpacing(4)
            }

            Spacer()
        }
        .padding(14)
        .background(Color(UIColor.systemBackground))
        .cornerRadius(12)
    }
}

#Preview {
    ContentView()
}
