// swift-tools-version: 6.2

//===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===//
//
//  Package.swift
//  llhttp-framework
//
//  Created by Fang Ling on 2026/12/5.
//
//  This source file is part of the LLHTTPFramework open source project
//
//  Copyright (c) 2026 Fang Ling <fangling@fangl.ing>
//  Licensed under Apache License v2.0
//
//  See LICENSE for license information
//
//  SPDX-License-Identifier: Apache-2.0
//
//===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===//

import PackageDescription

let package = Package(
  name: "llhttp-framework",
  products: [
    .library(name: "LLHTTPFramework", targets: ["LLHTTPFramework"])
  ],
  targets: [
    .target(
      name: "LLHTTPFramework",
      publicHeadersPath: "Includes"
    )
  ]
)
