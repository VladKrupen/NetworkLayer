//
//  Duration+Ex.swift
//  APIClient
//
//  Created by Vlad on 03.12.2026.
//

import Foundation

extension Duration {
    var timeInterval: TimeInterval {
        return Double(self.components.seconds)
        + Double(self.components.attoseconds) / 1_000_000_000_000_000_000
    }
}
