// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1400


/*
:name: default_nettype_port_net
:description: an input port without a port kind is a net of the default net type
:tags: 22.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`default_nettype tri0
module pulled_low (input a, output wire y);
  assign y = a;
endmodule

`default_nettype tri1
module pulled_high (input a, output wire y);
  assign y = a;
endmodule

`default_nettype wire
module top;
  wire y0, y1;
  pulled_low u0 (.a(), .y(y0));
  pulled_high u1 (.a(), .y(y1));

  initial begin
    #1;
    $display(":assert: ('%b' == '0')", y0);
    $display(":assert: ('%b' == '1')", y1);
  end
endmodule
