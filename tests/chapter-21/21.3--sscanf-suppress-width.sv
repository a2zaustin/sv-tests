// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1225


/*
:name: sscanf_suppress_width
:description: assignment suppression and maximum field width
:tags: 21.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int n, a, b;
  string s;

  initial begin
    n = $sscanf("17 4299", "%*d %2d%d", a, b);
    $display(":assert: ((%0d, %0d, %0d) == (2, 42, 99))", n, a, b);
    n = $sscanf("abcdef", "%3s", s);
    $display(":assert: ('%0d %s' == '1 abc')", n, s);
  end
endmodule
