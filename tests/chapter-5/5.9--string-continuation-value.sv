// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1741


/*
:name: string_continuation_value
:description: a backslash at the end of a line inside a string literal and the newline after it are both ignored
:tags: 5.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  string s, t;

  initial begin
    s = "abc\
def";
    t = "one\n\
two";
    $display(":assert: ('%s' == 'abcdef')", s);
    $display(":assert: (%0d == 6)", s.len());
    $display(":assert: (%0d == 7)", t.len());
    $display(":assert: (%0d == 10)", t.getc(3));
  end
endmodule
