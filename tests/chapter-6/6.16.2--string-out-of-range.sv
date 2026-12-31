// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1638
// Based on https://github.com/aionhw/xezim/issues/23


/*
:name: string_out_of_range
:description: putc, getc and substr with indices outside of the string
:tags: 6.16.2 6.16.3 6.16.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  string s = "Test";

  initial begin
    s.putc(4, "x");
    s.putc(-1, "x");
    s.putc(1, 0);
    $display(":assert: ('%s' == 'Test')", s);
    $display(":assert: (%0d == 0)", s.getc(4));
    $display(":assert: (%0d == 0)", s.getc(-1));
    $display(":assert: (%0d == 1)", s.substr(2, 1) == "");
    $display(":assert: (%0d == 1)", s.substr(-1, 1) == "");
    $display(":assert: (%0d == 1)", s.substr(1, 4) == "");
    $display(":assert: ('%s' == 'est')", s.substr(1, 3));
  end
endmodule
