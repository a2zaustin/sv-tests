// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2790
// Based on https://github.com/aionhw/xezim/issues/3117


/*
:name: sscanf_return_value
:description: $sscanf returns the number of matched items or EOF
:tags: 21.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int n, a, b;
  logic [7:0] unknown = 8'b0011_000x;

  initial begin
    a = 7;
    b = 8;
    n = $sscanf("", "%d", a);
    $display(":assert: (%0d == -1)", n);
    n = $sscanf("abc", "%d", a);
    $display(":assert: ((%0d, %0d) == (0, 7))", n, a);
    n = $sscanf("12 abc", "%d %d", a, b);
    $display(":assert: ((%0d, %0d, %0d) == (1, 12, 8))", n, a, b);
    // EOF for a source with x or z bits
    n = $sscanf(unknown, "%d", a);
    $display(":assert: (%0d == -1)", n);
  end
endmodule
