// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2485
// Based on https://github.com/aionhw/xezim/issues/2514


/*
:name: force_keeps_source
:description: force of an input port or a driven net leaves the source variable unchanged
:tags: 10.6.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module leaf(input wire [7:0] d, output wire [7:0] o);
  assign o = d + 8'h01;
endmodule

module top;
  logic [7:0] s = 8'hdc;
  wire [7:0] o, copy;
  leaf u(.d(s), .o(o));
  assign copy = s;

  initial begin
    #1;
    force u.d = 8'h33;
    force copy = 8'h77;
    #1;
    $display(":assert: ('%h' == 'dc')", s);
    $display(":assert: ('%h %h' == '33 34')", u.d, o);
    $display(":assert: ('%h' == '77')", copy);
    release u.d;
    release copy;
    #1;
    $display(":assert: ('%h' == 'dc')", s);
    $display(":assert: ('%h %h' == 'dc dd')", u.d, o);
    $display(":assert: ('%h' == 'dc')", copy);
  end
endmodule
