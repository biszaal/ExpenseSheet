import SwiftUI
import CoreData

struct AnalyticsView: View
{
    @Environment(\.managedObjectContext) var managedObjectContext: NSManagedObjectContext
    @FetchRequest(fetchRequest: TransactionData.getTransactionData()) var transactionData: FetchedResults<TransactionData>

    @State var currentTab = "category"

    @State var year: Int = Calendar.current.component(.year, from: Date())
    @State var month: Int = Calendar.current.component(.month, from: Date())

    @State var datePickerView: Bool = false

    @State var refreshPage: Bool = false

    var body: some View
    {
        VStack(spacing: 0)
            {
                // MARK: - Header
                HStack
                    {
                        Text("Analytics")
                            .font(AppTheme.Typography.largeTitle(weight: .bold))
                            .foregroundColor(.white)

                }
                .padding(AppTheme.Spacing.md)
                .padding(.top, (UIApplication.shared.windows.last?.safeAreaInsets.top)! + AppTheme.Spacing.xs)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(AppTheme.Colors.primary)
                    .animation(nil)     //fix animation bug
                
                // MARK: - Content
                Group
                    {
                        if !refreshPage         // this will turn on and off to refesh the page
                        {

                            VStack(spacing: AppTheme.Spacing.md)
                                {
                                    // MARK: - Month Navigation
                                    HStack
                                        {
                                            Button(action: {
                                                if self.month == 1
                                                {
                                                    self.year -= 1
                                                    self.month = 12
                                                }
                                                else {
                                                    self.month -= 1
                                                }

                                                self.refreshPage = true
                                                DispatchQueue.main.asyncAfter(deadline: .now() + 0.001) {   // wait
                                                    self.refreshPage = false
                                                }
                                            })
                                            {
                                                HStack(spacing: AppTheme.Spacing.xxs)
                                                    {
                                                        Image(systemName: "chevron.left")
                                                        Text("Previous")
                                                }
                                                .font(AppTheme.Typography.callout)
                                                .foregroundColor(AppTheme.Colors.primary)
                                            }

                                            Spacer()

                                            Text("\(String(year)) \(MonthView(year: year).monthToString(month: month))")
                                                .font(AppTheme.Typography.headline(weight: .bold))
                                                .foregroundColor(AppTheme.Colors.textPrimary)

                                            Spacer()

                                            if self.month == Calendar.current.component(.month, from: Date()) && self.year == Calendar.current.component(.year, from: Date())
                                            {   // this will prevent you to go to the future months and the "next" button will not apper
                                                Text("     ")  // the empty space is to align text
                                            } else
                                            {
                                                Button(action: {
                                                    if self.month == 12
                                                    {
                                                        self.year += 1
                                                        self.month = 1
                                                    }
                                                    else {
                                                        self.month += 1
                                                    }

                                                    self.refreshPage = true
                                                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.001) {   // wait
                                                        self.refreshPage = false
                                                    }
                                                })
                                                {
                                                    HStack(spacing: AppTheme.Spacing.xxs)
                                                        {
                                                            Text("Next")
                                                            Image(systemName: "chevron.right")
                                                    }
                                                    .font(AppTheme.Typography.callout)
                                                    .foregroundColor(AppTheme.Colors.primary)
                                                }
                                            }
                                    }
                                    .padding(.horizontal, AppTheme.Spacing.md)
                                    
                                    // MARK: - Pie Charts
                                    HStack(spacing: AppTheme.Spacing.sm)
                                        {

                                            MainWillChart(year: self.year, month: self.month)

                                            MainTypeChart(year: self.year, month: self.month)

                                    }
                                    .padding(.horizontal, AppTheme.Spacing.md)

                                    // MARK: - Category/Methods Breakdown
                                    VStack(spacing: 0)
                                        {
                                            Picker(selection: $currentTab, label: Text(""))
                                            {
                                                Text("Categories").tag("category")
                                                Text("Payment Methods").tag("methods")
                                            }
                                            .padding(AppTheme.Spacing.sm)
                                            .pickerStyle(SegmentedPickerStyle())

                                            Group
                                                {
                                                    if currentTab == "category"
                                                    {
                                                        CategoriesView(year: self.year, month: self.month)
                                                            .transition(AnyTransition.move(edge: .leading))
                                                    }
                                                    else if currentTab == "methods"
                                                    {
                                                        MethodsView(year: self.year, month: self.month)
                                                    }
                                            }
                                            .padding(AppTheme.Spacing.md)
                                    }
                                    .background(AppTheme.Colors.cardBackground)
                                    .cornerRadius(AppTheme.CornerRadius.medium)
                                    .themeShadow(AppTheme.Shadow.small)
                                    .padding(.horizontal, AppTheme.Spacing.md)
                                    .animation(.easeInOut)
                            }
                        }
                }
                Spacer()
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
    
    func listOfMonths(year: Int) -> [Int]
    {
        var months: [Int] = []
        for each in self.transactionData
        {
            if each.year == year {
                if !months.contains(Int(each.month))
                {
                    months.append(Int(each.month))
                }
            }
        }
        return months.sorted()
    }
}
