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
:name: config_param_defparam
:description: precedence of configuration parameters over defparam
:tags: 33.4.3
:top_module: cfg
*/
module adder #(parameter ID = "id", W = 8, EXPECTED = 0)();
  if (W != EXPECTED) $error("W has an unexpected value");
endmodule : adder

module sub;
  parameter WIDTH = 32;
  adder #(.ID("a1"), .EXPECTED(16)) a1();
  adder #(.ID("a2"), .EXPECTED(48), .W(WIDTH)) a2();
endmodule

module top;
  sub t();
  defparam t.WIDTH = 64;
  defparam t.a1.W = 16;
endmodule

config cfg;
  design top;
  instance top.t use #(.WIDTH(48));
endconfig
