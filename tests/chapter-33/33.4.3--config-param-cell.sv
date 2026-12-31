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
:name: config_param_cell
:description: configuration setting parameters by cell
:tags: 33.4.3
:top_module: cfg
*/
config cfg;
  design top;
  cell top use #(.A(1));
  cell f use #(.B(2));
endconfig

module f #(parameter int B);
  if (B != 2) $error("B was not set by the configuration");
endmodule

module top #(parameter int A);
  if (A != 1) $error("A was not set by the configuration");
  f foo();
endmodule
