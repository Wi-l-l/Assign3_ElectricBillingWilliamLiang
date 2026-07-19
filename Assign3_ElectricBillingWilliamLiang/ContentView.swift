//
//  ContentView.swift
//  Assign3_ElectricBillingWilliamLiang
//
//  Created by William Liang on 2026-07-14.
//

import SwiftUI

struct ContentView: View {
    //State of pricing toggle
    @State private var isTieredPricing = false
    
    var body: some View {
        Form{
            Toggle("Tiered Pricing?", isOn: $isTieredPricing)
            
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
        (totalConsumptionCharge * 0.13) - provincialRebate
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
        Section("Usage Details")
        {
            TextField("On peak usage", text: $onPeakUseAmt)
            TextField("Off peak usage", text: $offPeakUseAmt)
            TextField("Mid peak usage", text: $midPeakUseAmt)
        }
            
        Section("Consumption Charges")
        {
            //on-peak, off-peak, mid-peak, total
            Text("On-peak charges: $\(onPeakCharge, specifier: "%.2f")")
            Text("Off-peak charges: $\(offPeakCharge, specifier: "%.2f")")
            Text("Mid-peak charges: $\(midPeakCharge, specifier: "%.2f")")
            Text("Total consumption charges: $\(totalConsumptionCharge, specifier: "%.2f")")
                    .foregroundStyle(Color.blue)
            }
            
        Section("Regulatory Charges")
        {
            //provincial rebate(13.1%), HST (13% of Charges - Rebate), total
            Text("Provincial rebate (13.1%): $\(provincialRebate, specifier: "%.2f")")
            Text("HST (13% of Charges - Rebate): $\(hST, specifier: "%.2f")")
            Text("Total Regulatory Charges: $\(totalRegulatoryCharge, specifier: "%.2f")")
                .foregroundStyle(Color.blue)
        }
            
        Section("Bill Amount")
        {
            //net bill
            Text("Net Bill Amount: $\(netBillAmt, specifier: "%.2f")")
                .foregroundStyle(Color.red)
        }
    }
}

//tiered pricing view
struct tieredPricingView: View {
    var body: some View {
        //
    }
}

#Preview {
    ContentView()
}
