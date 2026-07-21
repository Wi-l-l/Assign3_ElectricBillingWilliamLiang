//
//  ContentView.swift
//  Assign3_ElectricBillingWilliamLiang
//
//  Created by William Liang on 2026-07-14.
//  Student ID: 991 830 711
//

import SwiftUI

///Main program view
struct ContentView: View {
    //Determines whether to show details of TOU pricing or tiered pricing
    @State private var isTieredPricing = false
    
    var body: some View {
        Form{
            Toggle("Tiered Pricing?", isOn: $isTieredPricing)
            
            //Display tiered pricing details only when toggled to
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

///TOU pricing view
struct timeOfUsePricingView: View {
    //Stores the usage details provided by the user
    @State private var onPeakUseAmt: String = ""
    @State private var offPeakUseAmt: String = ""
    @State private var midPeakUseAmt: String = ""
    
    //Charges used for the time-of-use pricing, per period
    private let onPeakRate: Double = 0.203
    private let offPeakRate: Double = 0.098
    private let midPeakRate: Double = 0.157
    
    //Calculate & return consumption charge for On-Peak usage
    private var onPeakCharge: Double
    {
        (Double(onPeakUseAmt) ?? 0) * onPeakRate
    }
    
    //Calculate & return consumption charge for Off-Peak usage
    private var offPeakCharge: Double
    {
        (Double(offPeakUseAmt) ?? 0) * offPeakRate
    }
    
    //Calculate & return consumption charge for Mid-Peak usage
    private var midPeakCharge: Double
    {
        (Double(midPeakUseAmt) ?? 0) * midPeakRate
    }
    
    //Calculate & return the sum of all consumption charges
    private var totalConsumptionCharge: Double
    {
        onPeakCharge + offPeakCharge + midPeakCharge
    }
    
    //Calculate & return provincial rebate
    private var provincialRebate: Double
    {
        totalConsumptionCharge * 0.131
    }
    
    //Calculate & return HST regulatory charge
    private var hST: Double
    {
        (totalConsumptionCharge - provincialRebate) * 0.13
    }
    
    //Calculate & return total regulatory charges
    private var totalRegulatoryCharge: Double
    {
        hST - provincialRebate
    }
    
    //Calculate & return the net electicity bill
    private var netBillAmt: Double
    {
        totalConsumptionCharge + totalRegulatoryCharge
    }
    
    var body: some View {
        Section("USAGE DETAILS")
        {
            //Entries to get usage details from the user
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
                //Display on-peak charges to two decimal places
                Text("$\(onPeakCharge, specifier: "%.2f")")
            }
            
            HStack
            {
                Text("Off-peak charges:")
                Spacer()
                //Display off-peak charges to two decimal places
                Text("$\(offPeakCharge, specifier: "%.2f")")
            }
            
            HStack
            {
                Text("Mid-peak charges:")
                Spacer()
                //Display mid-peak charges to two decimal places
                Text("$\(midPeakCharge, specifier: "%.2f")")
            }
            
            HStack
            {
                Text("Total consumption charges:")
                Spacer()
                //Display total consumption charges to two decimal places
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
                //Display provincial rebate to two decimal places
                Text("$\(provincialRebate, specifier: "%.2f")")
            }
            
            HStack
            {
                Text("HST (13% of Charges - Rebate):")
                Spacer()
                //Display HST charges to two decimal places
                Text("$\(hST, specifier: "%.2f")")
            }
            
            HStack{
                Text("Total Regulatory Charges:")
                Spacer()
                //Display total regulatory charges to two decimal places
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
                //Display net bill to two decimal places
                Text("$\(netBillAmt, specifier: "%.2f")")
                    
            }
            .foregroundStyle(Color.red)
        }
    }
}

///tiered pricing view
struct tieredPricingView: View {
    //Stores total electricity usage details from the user
    @State private var totalUsage: String = ""
    
    //Represents the maximum usage threshold for tier 1 pricing
    private var threshold: Double = 600
    
    //Represents the pricing rates for each tier
    private var t1Rate: Double = 0.12
    private var t2Rate: Double = 0.142
    
    //Returns the amount charged for tier 1 pricing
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
    
    //Returns the amount charged for tier 2 pricing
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
    
    //Returns the total consumption charge
    private var totalConsumptionCharges: Double
    {
        t1Charge + t2Charge
    }
    
    //Returns provincial rebate
    private var provincialRebate: Double
    {
        totalConsumptionCharges * 0.131
    }
    
    //Returns HST calculation
    private var hST: Double
    {
        (totalConsumptionCharges * 0.13) - provincialRebate
    }
    
    //Returns total regulatory charge
    private var totalRegulatoryCharges: Double
    {
        hST - provincialRebate
    }
    
    //Returns the net bill amount for tiered pricing
    private var netBillAmt: Double
    {
        totalConsumptionCharges + totalRegulatoryCharges
    }
    
    var body: some View {
        Section("USAGE DETAILS")
        {
            //Allows user to input total usage details
            TextField("Total usage", text: $totalUsage)
        }
        
        Section("CONSUMPTION CHARGES")
        {
            //Clearly display the charge amount for tier 1 pricing
            HStack
            {
                Text("Tier 1 charges:")
                Spacer()
                Text("$\(t1Charge, specifier: "%.2f")")
            }
            
            //Clearly display the charge amount for tier 2 pricing
            HStack
            {
                Text("Tier 2 charges:")
                Spacer()
                Text("$\(t2Charge, specifier: "%.2f")")
            }
            
            //Display the total consumption charge amount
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
            //Display calculated provincial rebate
            HStack
            {
                Text("Provincial Rebate (13.1%):")
                Spacer()
                Text("$\(provincialRebate, specifier: "%.2f")")
            }
            
            //Display calculated HST amount
            HStack
            {
                Text("HST (13% of Charges - Rebate):")
                Spacer()
                Text("$\(hST, specifier: "%.2f")")
            }
            
            //Display total regulatory charge amount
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
            //Display the net electric bill amount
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
