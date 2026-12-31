// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/185


/*
:name: ansi_output_port_initializer
:description: initial value in an ansi output variable port declaration
:tags: 23.2.2.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module sub(output logic [3:0] q = 4'd9);
endmodule

module top;
  wire [3:0] w;

  sub u(.q(w));

  initial #1 $display(":assert: (%0d == 9)", w);
endmodule
