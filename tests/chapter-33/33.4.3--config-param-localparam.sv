// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from slang (https://github.com/MikePopoloski/slang), tests/unittests/ast/ConfigTests.cpp
// Copyright (c) 2015-2026 Michael Popoloski, MIT license, see tests/LICENSE.slang


/*
:name: config_param_localparam
:description: configuration overriding parameters with its own localparam
:tags: 33.4.3
:top_module: cfg
*/
module adder #(parameter ID = "id", W = 8, EXPECTED = 0)();
  if (W != EXPECTED) $error("W has an unexpected value");
endmodule : adder

module top;
  parameter S = 16;
  adder #(.ID("a1"), .EXPECTED(16)) a1();
  adder #(.ID("a2"), .EXPECTED(24)) a2();
  adder #(.ID("a3"), .EXPECTED(8)) a3();
endmodule

config cfg;
  localparam S = 24;
  design top;
  instance top.a1 use #(.W(top.S));
  instance top.a2 use #(.W(S));
endconfig
