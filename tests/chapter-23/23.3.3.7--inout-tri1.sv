// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1060


/*
:name: inout_tri1_wire
:description: inout tri1 port connected to a wire becomes one tri1 net
:tags: 23.3.3.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module sub(input logic en, inout tri1 p);
  assign p = en ? 1'b0 : 1'bz;
endmodule

module top;
  logic en;
  wire w;

  sub u(.en(en), .p(w));

  initial begin
    en = 0;
    #1 $display(":assert: (('%b' == '1') and ('%b' == '1'))", w, u.p);
    en = 1;
    #1 $display(":assert: (('%b' == '0') and ('%b' == '0'))", w, u.p);
  end
endmodule
