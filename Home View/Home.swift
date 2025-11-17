import SwiftUI
import CoreData

struct Home: View
{
    @Environment(\.managedObjectContext) var managedObjectContext: NSManagedObjectContext
    @FetchRequest(fetchRequest: TransactionData.getTransactionData()) var transactionData: FetchedResults<TransactionData>

    @State var showTransactionView = false

    @State var yearStat = Calendar.current.component(.year, from: Date())
    @State var monthlyStatView = true

    @State var plusSize: CGFloat = 150 // for animation

    @State var refreshPage: Bool = false        //refresh

    @State var backgroundOpacity: Double = 0

    @State var hideAds: Bool = UserDefaults.standard.bool(forKey: "ads_removed")

    var body: some View
    {

        ZStack
            {
                VStack(spacing: 0)
                {
                    // MARK: - Header with Title and Add Button
                    HStack
                        {
                            Text("Expense Sheet")
                                .font(AppTheme.Typography.largeTitle(weight: .bold))
                                .foregroundColor(.white)

                            Spacer()

                            Button(action: {        // first start animation and after 0.3 second show the background
                                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3)
                                {
                                    self.backgroundOpacity = 0.4
                                }

                                withAnimation
                                    {
                                        self.showTransactionView.toggle()
                                        UIImpactFeedbackGenerator(style: .soft).impactOccurred()
                                }
                            }) {
                                Image(systemName: "plus")
                                    .font(.system(size: 24, weight: .semibold))
                                    .foregroundColor(.white)
                                    .frame(width: 56, height: 56)
                                    .background(
                                        Circle()
                                            .fill(AppTheme.Colors.accent)
                                            .scaleEffect(self.plusSize / 80)
                                )
                                    .themeShadow(AppTheme.Shadow.medium)
                            }
                            .onAppear()
                                {
                                    withAnimation(.spring(response: 1, dampingFraction: 0.4, blendDuration: 0.5))
                                    {
                                        self.plusSize = 80
                                    }
                            }
                            .onDisappear()
                                {
                                    self.plusSize = 150
                            }
                    }
                    .padding(AppTheme.Spacing.md)
                    .padding(.top, (UIApplication.shared.windows.last?.safeAreaInsets.top)! + AppTheme.Spacing.xs)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(AppTheme.Colors.primary)
                    
                    // MARK: - Main Content
                    if !self.refreshPage
                    {
                        RecentDataListView()
                            .cornerRadius(AppTheme.CornerRadius.medium)
                            .padding(AppTheme.Spacing.md)
                            .themeShadow(AppTheme.Shadow.small)

                        // MARK: - Monthly Statistics Card
                        VStack(spacing: 0)
                        {
                            Button(action: {
                                withAnimation(.easeInOut)
                                {
                                    self.monthlyStatView.toggle()
                                }
                            })
                            {
                                HStack
                                    {
                                        Text(String(yearStat))
                                            .font(AppTheme.Typography.title(weight: .bold))
                                            .foregroundColor(AppTheme.Colors.textPrimary)
                                        Image(systemName: monthlyStatView ? "chevron.down.circle.fill" : "chevron.up.circle.fill")
                                            .font(.system(size: 20))
                                            .foregroundColor(AppTheme.Colors.primary)
                                }
                            }
                            .padding(AppTheme.Spacing.md)

                            Group
                                {
                                    if monthlyStatView
                                    {
                                        MonthlyExpenses(year: self.yearStat)
                                    }
                                    else
                                    {
                                        VStack(spacing: AppTheme.Spacing.md)
                                        {
                                            Picker(selection: $yearStat, label: Text("")) {
                                                ForEach(self.listOfYears(), id: \.self) { eachYear in
                                                    Text(String(eachYear))
                                                }
                                            }
                                            .labelsHidden()
                                            .frame(height: 150)

                                            PrimaryButton(title: "Done", action: {
                                                withAnimation(.easeInOut)
                                                {
                                                    self.monthlyStatView = true
                                                }
                                            }, isFullWidth: false)
                                        }
                                        .transition(.move(edge: .bottom))
                                    }
                            }
                            .padding(AppTheme.Spacing.md)
                        }
                        .frame(maxWidth: .infinity)
                        .background(AppTheme.Colors.cardBackground)
                        .cornerRadius(AppTheme.CornerRadius.medium)
                        .themeShadow(AppTheme.Shadow.small)
                        .padding(.horizontal, AppTheme.Spacing.md)
                    }
                    
                    Spacer()

                    // MARK: - Ad Banner
                    if !hideAds
                    {
                        GoogleAdView(bannerId: "ca-app-pub-9776815710061950/1924102059")
                            .frame(maxWidth: .infinity, maxHeight: 50)
                            .padding(.top, AppTheme.Spacing.xs)
                    }
                }
                
                
                if self.showTransactionView
                {
                    GeometryReader
                        { _ in
                        NewTransactionView(showTransactionView: self.$showTransactionView)
                            .offset(y: 50)
                    }
                    .padding(.bottom, UIScreen.main.bounds.height / 3.5)
                    .background(
                        Color.black.opacity(self.backgroundOpacity).animation(.easeInOut(duration: 0.2))
                            .animation(nil)
                            .onTapGesture
                            {     // first remove background and start animation
                                self.backgroundOpacity = 0
                                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1)
                                {
                                    withAnimation {
                                        self.showTransactionView.toggle()
                                    }
                                }
                    })
                        .zIndex(1)  // put view always on the top of zStack
                        
                        .transition(AnyTransition.scale(scale: 0, anchor: .topTrailing).combined(with: AnyTransition.opacity))
                }
                
        }
        .edgesIgnoringSafeArea(.top)
        .edgesIgnoringSafeArea(.horizontal)
    }
    
    func listOfYears() -> [Int]
    {
        var years: [Int] = []
        for each in self.transactionData
        {
            if !years.contains(Int(each.year))
            {
                years.append(Int(each.year))
            }
        }
        return years.sorted(by: >)
    }
}
