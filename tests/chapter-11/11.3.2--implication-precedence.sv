// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2026


/*
:name: implication_precedence
:description: conditional operator binds tighter than implication and equivalence
:tags: 11.3.2
:type: simulation elaboration parsing
*/
module top;
  logic one = 1, zero = 0;
  logic r1, r2, r3;

  initial begin
    // (one ? zero : one) -> zero
    r1 = (one ? zero : one -> zero);
    // zero <-> (one ? one : one)
    r2 = (zero <-> one ? one : one);
    // zero -> (zero -> zero)
    r3 = (zero -> zero -> zero);
    $display(":assert: ('%b' == '1')", r1);
    $display(":assert: ('%b' == '0')", r2);
    $display(":assert: ('%b' == '1')", r3);
  end
endmodule
