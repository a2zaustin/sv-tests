// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/728
// Based on https://github.com/aionhw/xezim-core/issues/787


/*
:name: gate_array_connections
:description: gate arrays share scalar terminals and split vector terminals bit by bit
:tags: 28.3.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic en = 1;
  logic [3:0] v = 4'b0110;
  logic [3:0] d = 4'b1010;
  logic [3:0] c = 4'b1100;
  logic [7:4] in = 4'b0111;
  wire [3:0] n, t;
  wire [0:3] out;

  nand g1[3:0] (n, v, en);
  bufif1 g2[3:0] (t, d, c);
  // the least significant bits go to the right-hand index
  buf g3[0:3] (out, in);

  initial begin
    #1;
    $display(":assert: ('%b' == '1001')", n);
    $display(":assert: ('%b' == '10zz')", t);
    $display(":assert: ('%b' == '0111')", out);
  end
endmodule
