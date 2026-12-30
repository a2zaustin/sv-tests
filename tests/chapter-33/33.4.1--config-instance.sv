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
:name: config_instance
:description: configuration overriding the cell of an instance
:tags: 33.4.1
:top_module: cfg
*/
config cfg;
  design top;
  instance top.b.f2 use bar;
endconfig

module foo #(parameter ALLOWED = 0);
  if (!ALLOWED) $error("instance clause was not applied");
endmodule

module bar #(parameter ALLOWED = 0);
endmodule

module baz;
  foo #(.ALLOWED(1)) f1();
  foo f2();
endmodule

module top;
  baz b();
endmodule
