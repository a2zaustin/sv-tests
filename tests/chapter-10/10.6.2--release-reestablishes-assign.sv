// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1873


/*
:name: force_release_reestablishes_assign
:description: force overrides a procedural assign, which is reestablished on release
:tags: 10.6.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic q, r, a, b;

  initial begin
    a = 0;
    b = 1;
    assign q = a;
    force q = b;
    #1 $display(":assert: ('%b' == '1')", q);
    a = 1;
    b = 0;
    #1 $display(":assert: ('%b' == '0')", q);
    release q;
    #1 $display(":assert: ('%b' == '1')", q);

    // an assign executed during a force waits for the release
    force r = 1'b0;
    assign r = 1'b1;
    #1 $display(":assert: ('%b' == '0')", r);
    release r;
    #1 $display(":assert: ('%b' == '1')", r);
  end
endmodule
