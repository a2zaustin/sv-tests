// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/24


/*
:name: swrite_radix
:description: default radix of the $swrite tasks and an appended result
:tags: 21.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  string s;

  initial begin
    $swriteb(s, 4'd5);
    $display(":assert: ('%s' == '0101')", s);
    $swriteo(s, 8'd64);
    $display(":assert: ('%s' == '100')", s);
    $swriteh(s, 8'hab);
    $display(":assert: ('%s' == 'ab')", s);
    // An explicit format overrides the default radix.
    $swriteh(s, "%0d", 8'd10, 8'd11);
    $display(":assert: ('%s' == '100b')", s);

    s = "abc";
    $sformat(s, "%s-%0d", s, 42);
    $display(":assert: ('%s' == 'abc-42')", s);
  end
endmodule
