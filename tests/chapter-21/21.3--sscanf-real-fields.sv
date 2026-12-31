// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1489


/*
:name: sscanf_real_fields
:description: a real input field ends at the first character that cannot continue it
:tags: 21.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int n;
  real lo, hi;

  initial begin
    n = $sscanf("0.9-1.1", "%f-%f", lo, hi);
    $display(":assert: (%0d == 2)", n);
    $display(":assert: (abs(%f - 0.9) < 1e-5)", lo);
    $display(":assert: (abs(%f - 1.1) < 1e-5)", hi);
    n = $sscanf("-2.5e1 7", "%f%f", lo, hi);
    $display(":assert: (%0d == 2)", n);
    $display(":assert: (%f == -25.0)", lo);
    $display(":assert: (%f == 7.0)", hi);
  end
endmodule
