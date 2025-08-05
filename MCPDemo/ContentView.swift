//
//  ContentView.swift
//  MCPDemo
//
//  Created by Anushka on 03/08/25.
//

import SwiftUI
import MCP


struct ContentView: View {
    var body: some View {
        
        Text("MCP demo test")
            .onAppear{
                Task {
                    await connectToMCP()
                }
            }
    }
    
    func connectToMCP() async{
        let appName = Bundle.main.infoDictionary?["CFBundleName"] as? String ?? "MCPDemo"
        let version = Bundle.main.infoDictionary?["CFBundleSortVersionString"] as? String ?? "1.0.0"
        
        
        let client = Client(name: appName, version: version)
       // let transport = StdioTransport()
        
        let transport = HTTPClientTransport(
            endpoint: URL(string: "http://localhost:8080")!, // update actual MCP endpoint
            streaming: true //SSE support
        )
        
        do {
            let result = try await client.connect(transport: transport)
            
            if result.capabilities.tools != nil {
                print("Server supports tools")
            } else {
                print("No tool support")
            }
        } catch {
            print("Failed to connect: \(error)")
        }
        
        
    }
    
}

#Preview {
    ContentView()
}
