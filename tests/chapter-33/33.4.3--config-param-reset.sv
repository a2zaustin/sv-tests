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
:name: config_param_reset
:description: configuration resetting one parameter to its default
:tags: 33.4.3
:top_module: cfg
*/
module adder #(parameter ID = "id", W = 8, D = 512)();
  if (W != 8) $error("W was not reset to its default value");
  if (D != 1024) $error("D should keep the value set by the instance");
endmodule : adder

module top;
  parameter WIDTH = 64, DEPTH = 1024, ID = "A1";
  adder #(.ID(ID), .W(WIDTH), .D(DEPTH)) a1();
endmodule

config cfg;
  design top;
  instance top.a1 use #(.W());
endconfig
