// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from slang (https://github.com/MikePopoloski/slang), tests/unittests/ast/CheckerTests.cpp
// Copyright (c) 2015-2026 Michael Popoloski, MIT license, see tests/LICENSE.slang


/*
:name: checker_port_connections
:description: ordered, named, implicit and wildcard checker port connections
:tags: 17.3
:unsynthesizable: 1
*/
checker c(logic a, b, event clock, output bit both);
  a1: assert property (@clock a || b);
  always_comb both = a && b;
endchecker

module top;
  logic a, b;
  event clock;
  bit both, both1, both2, both3;

  c c1(a, b, clock, both1);
  c c2(.a(a), .b(b), .clock(clock), .both(both2));
  c c3(.a, .b, .clock, .both(both3));
  c c4(.*);
endmodule
