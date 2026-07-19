//
//  ContentView.swift
//  Assign3_ElectricBillingWilliamLiang
//
//  Created by William Liang on 2026-07-14.
//  Student ID: 991 830 711
//

import SwiftUI

struct ContentView: View {
    //State of pricing toggle
    @State private var isTieredPricing = false
    
    var body: some View {
        Form{
            Toggle("Tiered Pricing?", isOn: $isTieredPricing)
            
            //Toggle between TOU pricing & tiered pricing
            if (isTieredPricing)
            {
                tieredPricingView()
            }
            else
            {
                timeOfUsePricingView()
            }
        }
    }
}

//time-of-use pricing view
struct timeOfUsePricingView: View {
    //State of user entry fields
    @State private var onPeakUseAmt: String = ""
    @State private var offPeakUseAmt: String = ""
    @State private var midPeakUseAmt: String = ""
    
    //Rates for the time of use periods
    private let onPeakRate: Double = 0.203
    private let offPeakRate: Double = 0.098
    private let midPeakRate: Double = 0.157
    
    //Calculate consumption charges
    private var onPeakCharge: Double
    {
        (Double(onPeakUseAmt) ?? 0) * onPeakRate
    }
    
    private var offPeakCharge: Double
    {
        (Double(offPeakUseAmt) ?? 0) * offPeakRate
    }
    
    private var midPeakCharge: Double
    {
        (Double(midPeakUseAmt) ?? 0) * midPeakRate
    }
    
    private var totalConsumptionCharge: Double
    {
        onPeakCharge + offPeakCharge + midPeakCharge
    }
    
    //Calculate Regulatory charges
    private var provincialRebate: Double
    {
        totalConsumptionCharge * 0.131
    }
    
    private var hST: Double
    {
        (totalConsumptionCharge - provincialRebate) * 0.13
    }
    
    private var totalRegulatoryCharge: Double
    {
        hST - provincialRebate
    }
    
    private var netBillAmt: Double
    {
        totalConsumptionCharge + totalRegulatoryCharge
    }
    
    var body: some View {
        Section("USAGE DETAILS")
        {
            TextField("On peak usage", text: $onPeakUseAmt)
            TextField("Off peak usage", text: $offPeakUseAmt)
            TextField("Mid peak usage", text: $midPeakUseAmt)
        }
            
        Section("CONSUMPTION CHARGES")
        {
            HStack
            {
                Text("On-peak charges:")
                Spacer()
                Text("$\(onPeakCharge, specifier: "%.2f")")
            }
            
            HStack
            {
                Text("Off-peak charges:")
                Spacer()
                Text("$\(offPeakCharge, specifier: "%.2f")")
            }
            
            HStack
            {
                Text("Mid-peak charges:")
                Spacer()
                Text("$\(midPeakCharge, specifier: "%.2f")")
            }
            
            HStack
            {
                Text("Total consumption charges:")
                Spacer()
                Text("$\(totalConsumptionCharge, specifier: "%.2f")")
            }
            .foregroundStyle(Color.blue)
        }
            
        Section("REGULATORY CHARGES")
        {
            HStack
            {
                Text("Provincial rebate (13.1%):")
                Spacer()
                Text("$\(provincialRebate, specifier: "%.2f")")
            }
            
            HStack
            {
                Text("HST (13% of Charges - Rebate):")
                Spacer()
                Text("$\(hST, specifier: "%.2f")")
            }
            
            HStack{
                Text("Total Regulatory Charges:")
                Spacer()
                Text("$\(totalRegulatoryCharge, specifier: "%.2f")")
            }
            .foregroundStyle(Color.blue)
        }
            
        Section("BILL AMOUNT")
        {
            HStack
            {
                Text("Net Bill Amount:")
                Spacer()
                Text("$\(netBillAmt, specifier: "%.2f")")
                    
            }
            .foregroundStyle(Color.red)
        }
    }
}

//tiered pricing view
struct tieredPricingView: View {
    @State private var totalUsage: String = ""
    
    private var threshold: Double = 600
    private var t1Rate: Double = 0.12
    private var t2Rate: Double = 0.142
    
    private var t1Charge: Double
    {
        let t1UsageValue = Double(totalUsage) ?? 0
        
        if (t1UsageValue <= threshold)
        {
            return t1UsageValue * 0.12
        }
        else
        {
            return threshold * 0.12
        }
    }
    
    private var t2Charge: Double
    {
        let t2UsageValue = Double(totalUsage) ?? 0
        
        if (t2UsageValue <= threshold)
        {
            return 0
        }
        else
        {
            return (t2UsageValue-threshold) * t2Rate
        }
    }
    
    private var totalConsumptionCharges: Double
    {
        t1Charge + t2Charge
    }
    
    private var provincialRebate: Double
    {
        totalConsumptionCharges * 0.131
    }
    
    private var hST: Double
    {
        (totalConsumptionCharges * 0.13) - provincialRebate
    }
    
    private var totalRegulatoryCharges: Double
    {
        hST - provincialRebate
    }
    
    private var netBillAmt: Double
    {
        totalConsumptionCharges + totalRegulatoryCharges
    }
    
    var body: some View {
        Section("USAGE DETAILS")
        {
            TextField("Total usage", text: $totalUsage)
        }
        
        Section("CONSUMPTION CHARGES")
        {
            HStack
            {
                Text("Tier 1 charges:")
                Spacer()
                Text("$\(t1Charge, specifier: "%.2f")")
            }
            
            HStack
            {
                Text("Tier 2 charges:")
                Spacer()
                Text("$\(t2Charge, specifier: "%.2f")")
            }
            
            HStack
            {
                Text("Total consumption charges:")
                Spacer()
                Text("$\(totalConsumptionCharges, specifier: "%.2f")")
            }
            .foregroundStyle(Color.blue)
        }
        
        Section("REGULATORY CHARGES")
        {
            HStack
            {
                Text("Provincial Rebate (13.1%):")
                Spacer()
                Text("$\(provincialRebate, specifier: "%.2f")")
            }
            
            HStack
            {
                Text("HST (13% of Charges - Rebate):")
                Spacer()
                Text("$\(hST, specifier: "%.2f")")
            }
            
            HStack
            {
                Text("Total regulatory charges:")
                Spacer()
                Text("$\(totalRegulatoryCharges, specifier: "%.2f")")
            }
            .foregroundStyle(Color.blue)
        }
        
        Section("BILL AMOUNT")
        {
            HStack
            {
                Text("Net Bill Amount:")
                Spacer()
                Text("$\(netBillAmt, specifier: "%.2f")")
            }
            .foregroundStyle(Color.red)
        }
    }
}

#Preview {
    ContentView()
}
