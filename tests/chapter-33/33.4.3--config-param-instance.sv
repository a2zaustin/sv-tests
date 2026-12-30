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
:name: config_param_instance
:description: configuration overriding parameters of instances
:tags: 33.4.3
:top_module: cfg
*/
module adder #(parameter ID = "id", W = 8, D = 512)();
  if (W != 32) $error("W was not set by the configuration");
  if (D != 512) $error("D should keep its default value");
endmodule : adder

module top;
  parameter WIDTH = 16;
  adder a1();
endmodule

config cfg;
  design top;
  instance top use #(.WIDTH(32));
  instance top.a1 use #(.W(top.WIDTH));
endconfig
