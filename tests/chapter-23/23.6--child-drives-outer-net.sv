// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3158


/*
:name: child_drives_outer_net
:description: a child instance adds a driver to a net of the top module by its full name
:tags: 23.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module child;
  assign top.a = 1'b1;
endmodule

module top;
  wire a;
  logic en;

  assign a = en ? 1'b0 : 1'bz;

  child u();

  initial begin
    en = 0;
    #1 $display(":assert: ('%b' == '1')", a);
    en = 1;
    #1 $display(":assert: ('%b' == 'x')", a);
    en = 0;
    #1 $display(":assert: ('%b' == '1')", a);
  end
endmodule
