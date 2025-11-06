//
//  ContentView.swift
//  IncrementerAppMVVM
//
//  Created by Ramesh Gopanwar on 06/11/25.
//

import SwiftUI

struct ContentView: View {
    //need to use @observedObject, as published value needs to be received
    @ObservedObject private var counterVM: CounterViewModel
    
    //to initialise counterVM, as ContentView is rootView--> this will be created when app is run
    init() {
        counterVM = CounterViewModel()
    }
    
    var body: some View {
        //start ppoint of view load
        VStack {
            if counterVM.premium {
                Text("PREMIUM")
                    .frame(width: 200, height: 200)
                    .background(.red)
                    .foregroundColor(.white)
                    .animation(.easeInOut)
                    .font(.largeTitle)
            } else {
                Text("")
                    .frame(width: 200, height: 200)
                    .font(.largeTitle)
            }
            //ternary can be used like below for checking premium
//            Text(counterVM.premium ? "PREMIUM" : "")
//                .frame(width: 200, height: 200)
//                .font(.largeTitle)
            
            Text("\(self.counterVM.value)").font(.title)
            Button("Increment") {
                self.counterVM.increment()
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}


//in MVVM--> view talks to viewModel
