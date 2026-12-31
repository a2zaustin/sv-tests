// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c29_udp.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: udp_z_input
:description: a udp treats z as x, and unlisted input combinations give x
:tags: 29.3.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
primitive p (o, a, b);
  output o;
  input a, b;
  table
    0 0 : 0;
    1 0 : 0;
    x 0 : 1;
  endtable
endprimitive

module top;
  logic a, b;
  wire o;

  p u (o, a, b);

  initial begin
    a = 1; b = 0;
    #1 $display(":assert: ('%b' == '0')", o);
    a = 1'bz;
    #1 $display(":assert: ('%b' == '1')", o);
    a = 1; b = 1;
    #1 $display(":assert: ('%b' == 'x')", o);
  end
endmodule
