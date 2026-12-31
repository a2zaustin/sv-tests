// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1170
// Based on https://github.com/aionhw/xezim/issues/759
// Based on https://github.com/aionhw/xezim/issues/813


/*
:name: assignment_pattern_contexts
:description: assignment patterns as return value, argument and conditional operands
:tags: 10.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef struct { int code; string text; } msg_t;
  typedef struct packed { bit a; bit b; } bits_t;

  function automatic msg_t make();
    return '{7, "seven"};
  endfunction
  function automatic string describe(input msg_t m);
    return $sformatf("%s-%0d", m.text, m.code);
  endfunction

  msg_t m;
  bits_t s;
  bit sel;

  initial begin
    m = make();
    $display(":assert: (%0d == 7)", m.code);
    $display(":assert: ('%s' == 'seven')", m.text);
    $display(":assert: ('%s' == 'tri-3')", describe('{text: "tri", code: 3}));
    sel = 1;
    s = sel ? '{1, 0} : '{0, 1};
    $display(":assert: ('%b' == '10')", s);
    sel = 0;
    s = sel ? '{1, 0} : '{0, 1};
    $display(":assert: ('%b' == '01')", s);
  end
endmodule
