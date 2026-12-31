// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3127


/*
:name: tri0_tri1_pull
:description: tri0 and tri1 nets pull undriven bits, also as input ports
:tags: 6.6.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module pulled (input tri1 p, output wire q);
  assign q = p;
endmodule

module top;
  logic d = 1'bz;
  tri0 [3:0] t0;
  tri1 [3:0] t1;
  tri0 u0;
  tri1 u1;
  wire q_var, q_open;

  assign t0 = 4'b01xz;
  assign t1 = 4'b01xz;

  pulled a (.p(d), .q(q_var));
  pulled b (.p(), .q(q_open));

  initial begin
    #1;
    $display(":assert: ('%b' == '01x0')", t0);
    $display(":assert: ('%b' == '01x1')", t1);
    $display(":assert: ('%b%b' == '01')", u0, u1);
    $display(":assert: ('%b%b' == '11')", q_var, q_open);
    d = 1'b0;
    #1;
    $display(":assert: ('%b' == '0')", q_var);
  end
endmodule
