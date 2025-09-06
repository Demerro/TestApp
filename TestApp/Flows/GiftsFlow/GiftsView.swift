//
//  GiftsView.swift
//  TestApp
//
//  Created by Nikita Prokhorchuk on 5.09.25.
//

import SwiftUI

struct GiftsView: View {
    
    var body: some View {
        ZStack {
            Color.darkBlueVeryLight
                .ignoresSafeArea()
            
            ScrollView(.vertical) {
                VStack(spacing: 20.0) {
                    locationContainer
                        .padding([.horizontal, .top], 20.0)
                    
                    VStack(spacing: 5.0) {
                        headerContainer
                            .padding(.horizontal, 20.0)
                        
                        newsContainer
                    }
                    
                    collections
                    
                    categories
                        .padding(.horizontal, 20.0)
                }
            }
            .scrollIndicators(.never)
        }
    }
    
    private var locationContainer: some View {
        HStack {
            Spacer()
            
            Button {
            } label: {
                Text("\(Locale.deliverTo) 🇺🇸 USD")
                    .font(.baseText)
                
                Images.chevronDown
            }
        }
    }
    
    private var headerContainer: some View {
        HStack {
            Text(Locale.gifts)
                .font(.title2)
                .foregroundStyle(Color.darkBlueDark)
            
            Spacer()
            
            Button {
                
            } label: {
                HStack {
                    Images.magnifyingGlass
                    
                    Text(Locale.search)
                        .font(.body)
                }
                .foregroundStyle(Color.darkBlueLight)
            }
            .buttonStyle(.borderedProminent)
            .tint(Color.white)
        }
    }
    
    private var newsContainer: some View {
        ScrollView(.horizontal) {
            HStack(alignment: .bottom) {
                HStack {
                    VStack(spacing: 15.0) {
                        Text(Locale.holidaysSoon)
                            .font(.title3)
                            .foregroundStyle(Color.lightRed)
                        
                        Button {
                        } label: {
                            Text(Locale.callToAction)
                                .font(.menu2)
                                .foregroundStyle(Color.darkBlueDark)
                        }
                        .tint(.white)
                        .buttonStyle(.borderedProminent)
                        .buttonBorderShape(.capsule)
                    }
                    .padding(15.0)
                    
                    Images.bouquet
                        .resizable()
                        .scaledToFit()
                        .clipShape(RoundedRectangle(cornerRadius: 16.0))
                }
                .frame(width: 350.0)
                .background {
                    RoundedRectangle(cornerRadius: 16.0)
                        .fill(Color.darkRed)
                }
                
                VStack(alignment: .leading, spacing: 10.0) {
                    Text(Locale.upcomingHolidays)
                        .font(.headline2)
                        .foregroundStyle(Color.darkBlueDark)
                    
                    Text(Locale.explore)
                        .font(.baseText)
                        .foregroundStyle(Color.darkBlueDark)
                    
                    Button {
                    } label: {
                        Text(Locale.addHolidays)
                            .font(.menu2)
                            .foregroundStyle(Color.crimson)
                    }
                    .tint(.white)
                    .buttonStyle(.borderedProminent)
                    .buttonBorderShape(.capsule)
                }
                .padding(15.0)
                .frame(width: 350.0)
                .background {
                    RoundedRectangle(cornerRadius: 16.0)
                        .fill(Color.darkBlueNormalGray)
                }
            }
            .padding(.horizontal, 20.0)
        }
        .scrollIndicators(.never)
        .scrollTargetBehavior(.paging)
    }
    
    private var collections: some View {
        ScrollView(.horizontal) {
            HStack(alignment: .top, spacing: 20.0) {
                ForEach(Category.allCases, id: \.self) { category in
                    CollectionItem(image: category.image, title: category.title)
                }
                
                Button {
                } label: {
                    Text(Locale.showAll)
                        .font(.menu)
                        .foregroundStyle(Color.darkBlueDark)
                        .frame(maxHeight: .infinity)
                }
            }
            .padding(.horizontal, 20.0)
        }
        .scrollIndicators(.never)
    }
    
    private var categories: some View {
        VStack(spacing: 20.0) {
            Button {
            } label: {
                Text(Locale.viewAllCategories)
                    .font(.menu3)
                    .foregroundStyle(Color.darkBlueDark)
            }
            .padding(10.0)
            .background {
                Capsule()
                    .stroke(style: StrokeStyle(lineWidth: 1.0))
                    .fill(Color.darkBluePrelight)
            }
            
            HStack {
                ForEach([Locale.giftboxes, Locale.forHer, Locale.popular], id: \.self) { title in
                    CategoryButton(title: title) {
                    }
                }
            }
            
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 150.0))]) {
                CategoryItem(image: Images.set1) {
                }
                CategoryItem(image: Images.set2) {
                }
            }
        }
        .padding(20.0)
        .background {
            RoundedRectangle(cornerRadius: 16.0)
                .fill(Color.white)
        }
    }
}

extension GiftsView {
    
    private struct Locale {
        static let deliverTo = "Deliver to"
        
        static let gifts = "GIFTS"
        static let search = "Search"
        
        static let holidaysSoon = "UPCOMING HOLIDAYS SOON"
        static let callToAction = "Call to action"
        static let upcomingHolidays = "Upcoming Holidays"
        static let explore = "Explore more events & add special days to your list! The result is a line of skincare products that delivers the very best"
        static let addHolidays = "Add Holidays"
        
        static let nextDayDelivery = "Next Day Delivery"
        static let newPopularArrivals = "New Popular Arrivals"
        static let mixedFlowers = "Mixed Flowers"
        static let thankYou = "Thank you"
        static let showAll = "Show all"
        
        static let viewAllCategories = "View all categories"
        static let giftboxes = "Giftboxes"
        static let forHer = "For Her"
        static let popular = "Popular"
    }
}

extension GiftsView {
    
    private struct Images {
        static let chevronDown = Image(systemName: "chevron.down")
        
        static let magnifyingGlass = Image(systemName: "magnifyingglass")
        
        static let bouquet = Image(.bouquet)
        
        static let set1 = Image(.set1)
        static let set2 = Image(.set2)
    }
}

extension GiftsView {
    
    private enum Category: Hashable, CaseIterable {
        case cosmetics, flowers, lipsticks, perfume
        
        var image: Image {
            switch self {
            case .cosmetics:
                Image(.cosmetics)
            case .flowers:
                Image(.flowers)
            case .lipsticks:
                Image(.lipsticks)
            case .perfume:
                Image(.perfume)
            }
        }
        
        var title: String {
            switch self {
            case .cosmetics:
                Locale.nextDayDelivery
            case .flowers:
                Locale.newPopularArrivals
            case .lipsticks:
                Locale.mixedFlowers
            case .perfume:
                Locale.thankYou
            }
        }
    }
}
