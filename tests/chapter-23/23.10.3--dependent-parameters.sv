// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_param_type_dep_chain.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: dependent_parameters
:description: defaults that depend on an overridden parameter
:tags: 23.10.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module sub #(
  parameter int W = 8,
  parameter type T = logic [W-1:0],
  parameter T INIT = '1,
  parameter int DBL = W * 2
);
endmodule

module top;
  sub a();
  sub #(.W(4)) b();
  sub #(.W(16), .INIT(16'hbeef)) c();

  initial begin
    $display(":assert: ((%0d == 8) and ('%h' == 'ff') and (%0d == 16))", $bits(a.INIT), a.INIT, a.DBL);
    $display(":assert: ((%0d == 4) and ('%h' == 'f') and (%0d == 8))", $bits(b.INIT), b.INIT, b.DBL);
    $display(":assert: ((%0d == 16) and ('%h' == 'beef') and (%0d == 32))", $bits(c.INIT), c.INIT, c.DBL);
  end
endmodule
