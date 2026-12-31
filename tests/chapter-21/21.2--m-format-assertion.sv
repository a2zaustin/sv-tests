// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/419


/*
:name: m_format_assertion
:description: %m in the action block of a labeled concurrent assertion
:tags: 21.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module other(input logic clk, output logic o);
  assign o = ~clk;
endmodule

module top;
  logic clk = 0;
  logic o;
  string where = "";

  other u(.clk(clk), .o(o));

  ap: assert property (@(posedge clk) 1) $sformat(where, "%m");

  initial begin
    #5 clk = 1;
    #5 $display(":assert: ('%s' == 'top.ap')", where);
  end
endmodule
