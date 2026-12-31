// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1638
// Based on https://github.com/aionhw/xezim/issues/1132


/*
:name: enum_next_wrap
:description: next and prev with a step that wraps and with a value that is no member
:tags: 6.19.5.3 6.19.5.4 6.19.5.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef enum {A = 1, B = 2, C = 4} two_state_e;
  typedef enum logic [2:0] {D = 1, E = 2} four_state_e;
  two_state_e e = A;
  two_state_e bad = two_state_e'(3);
  four_state_e bad4 = four_state_e'(3);

  initial begin
    $display(":assert: (%0d == 1)", e.next(3));
    $display(":assert: (%0d == 2)", e.next(4));
    $display(":assert: (%0d == 4)", e.prev());
    $display(":assert: (%0d == 4)", e.prev(4));
    // not a member: the default initial value of the type, and no name
    $display(":assert: (%0d == 0)", bad.next());
    $display(":assert: (%0d == 0)", bad.prev());
    $display(":assert: ('%b' == 'xxx')", bad4.next());
    $display(":assert: (%0d == 1)", bad.name() == "");
  end
endmodule
