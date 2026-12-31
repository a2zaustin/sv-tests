// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/553
// Based on https://github.com/aionhw/xezim/issues/2115


/*
:name: inout_select_connection
:description: inout ports connected to a part-select and to a concatenation of nets
:tags: 23.3.3.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module sub(inout [1:0] p);
  assign p[0] = 1'b1;
endmodule

module top;
  wire [3:0] v;
  wire a, b;

  sub u1(.p(v[2:1]));
  sub u2(.p({b, a}));

  initial begin
    #1;
    $display(":assert: ('%b' == 'zz1z')", v);
    $display(":assert: (('%b' == '1') and ('%b' == 'z'))", a, b);
  end
endmodule
