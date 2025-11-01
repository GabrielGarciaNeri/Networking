//
//  ContentView.swift
//  Networking
//
//  Created by Jr . on 10/21/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var vm = PostsViewModel()
    
    var body: some View {
        NavigationStack {
            VStack{
                Picker("User", selection: $vm.selectedUserId) {
                    Text("All").tag(nil as Int?)
                    Text("1").tag(1 as Int?)
                    Text("2").tag(2 as Int?)
                    Text("3").tag(3 as Int?)
                    Text("4").tag(4 as Int?)
                    Text("5").tag(5 as Int?)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                
                
                switch vm.state {
                case .idle, .loading:
                    VStack {
                        ProgressView("Loading posts...")
                    }
                case .loaded:
                    List(vm.posts) { post in
                        VStack(alignment: .leading){
                            Text(post.title)
                                .font(Font.headline)
                            Text(post.body)
                                .lineLimit(2)
                        }
                    }
                    .refreshable {
                        await vm.load()
                    }
                case .failed(let err):
                    VStack(spacing: 12) {
                        Text("Couldn’t load posts")
                            .font(.headline)
                        Text(err.errorDescription ?? "Please try again.")
                            .foregroundStyle(.secondary)
                        Button("Retry") {
                            Task { await vm.load() }
                        }
                    }
                }
                 
            }
            .navigationTitle("Posts")
            
            // loads the posts
            .task{
                await vm.load()
            }
            // Refresh when a new user is selected
            .onChange(of: vm.selectedUserId) { _ in
                Task { await vm.load() }
            }
        }
    }
}

