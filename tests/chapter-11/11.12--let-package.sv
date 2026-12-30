// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from slang (https://github.com/MikePopoloski/slang), tests/unittests/ast/MemberTests.cpp
// Copyright (c) 2015-2026 Michael Popoloski, MIT license, see tests/LICENSE.slang


/*
:name: let_package
:description: let construct imported from a package
:tags: 11.12
*/
package pex_gen9_common_expressions;
  let valid_arb(request, valid, override) = |(request & valid) || override;
endpackage

module top(input logic [1:0] req, vld, input logic ovr, output logic arb);
  import pex_gen9_common_expressions::*;

  always_comb arb = valid_arb(.request(req), .valid(vld), .override(ovr));
endmodule
