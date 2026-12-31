// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2383
// Based on https://github.com/aionhw/xezim/issues/2565
// Based on https://github.com/aionhw/xezim/issues/1873


/*
:name: force_net_select
:description: force and release of whole nets and of net selects
:tags: 10.6.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic [3:0] a = 4'h3, b = 4'h9;
  wire [7:0] v;
  wire undriven;
  assign v = {a, b};

  initial begin
    #1 force v = 8'hc4;
    #1 $display(":assert: ('%h' == 'c4')", v);
    // the released part follows its driver again
    release v[3:0];
    #1 $display(":assert: ('%h' == 'c9')", v);
    b = 4'h6;
    #1 $display(":assert: ('%h' == 'c6')", v);
    release v;
    #1 $display(":assert: ('%h' == '36')", v);

    // the bits next to a forced bit follow the driver
    force v[5] = 1'b0;
    #1 $display(":assert: ('%h' == '16')", v);
    a = 4'hf;
    b = 4'h1;
    #1 $display(":assert: ('%h' == 'd1')", v);
    release v[5];
    #1 $display(":assert: ('%h' == 'f1')", v);

    // the forcing expression is tracked
    force v = {b, a};
    #1 $display(":assert: ('%h' == '1f')", v);
    a = 4'h2;
    #1 $display(":assert: ('%h' == '12')", v);
    release v;
    #1 $display(":assert: ('%h' == '21')", v);

    // a net without drivers returns to z
    force undriven = 1'b1;
    #1 $display(":assert: ('%b' == '1')", undriven);
    release undriven;
    #1 $display(":assert: ('%b' == 'z')", undriven);
  end
endmodule
