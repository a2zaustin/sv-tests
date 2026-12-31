// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1223


/*
:name: format_escaped_backslash
:description: an escaped backslash does not escape the format specification after it
:tags: 21.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  string s;

  initial begin
    s = $sformatf("\\%h", 8'h07);
    $display(":assert: (%0d == 3)", s.len());
    $display(":assert: (%0d == 92)", s[0]);
    $display(":assert: ('%s' == '07')", s.substr(1, 2));

    // a, backslash, n, b
    s = $sformatf("a\\nb");
    $display(":assert: (%0d == 4)", s.len());

    s = $sformatf("%0d%%", 50);
    $display(":assert: ('%s' == '50' + chr(37))", s);
  end
endmodule
