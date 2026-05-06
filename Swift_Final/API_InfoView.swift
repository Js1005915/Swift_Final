//
//  API_InfoView.swift
//  Swift_Final
//
//  Created by SCHUMANN, JOSHUA on 4/27/26.
//

import SwiftUI

struct API_InfoView: View {
    var body: some View {
        Text("PlayerDB")
            .font(.title)
        Text("https://playerdb.co/")
            .font(.headline)
            .padding()
        Text("Student: Joshua Schumann")
            .font(.caption)
            .padding()
    }
}

#Preview {
    API_InfoView()
}
