// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1998
// Based on https://github.com/aionhw/xezim-core/issues/376


/*
:name: implicit_name_connection_generate
:description: implicit .name connections use the names of the generate block
:tags: 23.3.2.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module sub(input logic [7:0] din, output logic [7:0] dout);
  assign dout = din;
endmodule

module top;
  logic [7:0] din, dout;
  logic [7:0] res [2];

  assign din = 8'hff;

  for (genvar i = 0; i < 2; i++) begin : g
    logic [7:0] din, dout;
    assign din = 8'ha0 + i;
    sub u(.din, .dout);
    assign res[i] = dout;
  end

  if (1) begin : h
    logic [7:0] din, dout;
    assign din = 8'h5c;
    sub u(.*);
  end

  initial begin
    #1;
    $display(":assert: ('%h' == 'a0')", res[0]);
    $display(":assert: ('%h' == 'a1')", res[1]);
    $display(":assert: ('%h' == '5c')", h.dout);
    $display(":assert: ('%h' == 'xx')", dout);
  end
endmodule
