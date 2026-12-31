// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/163


/*
:name: wildcard_connection_missing_name
:description: .* with a port that has no matching name in the instantiating scope
:tags: 23.3.2.4
:should_fail_because: .* does not create an implicit net for the unmatched port b
*/
module sub(input logic a, output logic b);
  assign b = a;
endmodule

module top;
  logic a;

  sub u(.*);
endmodule
