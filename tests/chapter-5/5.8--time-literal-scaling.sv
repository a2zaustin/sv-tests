// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_time_literals.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: time_literal_scaling
:description: a time literal is scaled to the time unit and rounded to the time precision
:tags: 5.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`timescale 100ps/10ps
module top;
  realtime t;

  initial begin
    t = 2.1ns;
    $display(":assert: (%0.3f == 21.0)", t);
    t = 40ps;
    $display(":assert: (%0.3f == 0.4)", t);
    t = 44ps;
    $display(":assert: (%0.3f == 0.4)", t);
    t = 1us;
    $display(":assert: (%0.3f == 10000.0)", t);
  end
endmodule
