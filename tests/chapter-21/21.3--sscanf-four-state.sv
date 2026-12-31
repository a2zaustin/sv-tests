// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1377


/*
:name: sscanf_four_state
:description: x and z digits in $sscanf conversions
:tags: 21.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int n;
  logic [3:0] v;
  logic [7:0] h;

  initial begin
    n = $sscanf("xx01", "%b", v);
    $display(":assert: ('%0d %b' == '1 xx01')", n, v);
    n = $sscanf("zZ10", "%b", v);
    $display(":assert: ('%0d %b' == '1 zz10')", n, v);
    n = $sscanf("x1", "%h", h);
    $display(":assert: ('%0d %b' == '1 xxxx0001')", n, h);
    n = $sscanf("1z", "%o", h);
    $display(":assert: ('%0d %b' == '1 00001zzz')", n, h);
  end
endmodule
