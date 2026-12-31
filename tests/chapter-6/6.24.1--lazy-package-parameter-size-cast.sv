// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/lazyverilog/LazyVerilog/issues/72


/*
:name: lazy_package_parameter_size_cast
:description: size cast whose size is a package-qualified parameter
:tags: 6.24.1
:type: simulation elaboration parsing
*/
package top_pkg;
  localparam int AW = 4;
endpackage

module top;
  logic [7:0] wide;

  initial begin
    wide = 8'ha5;
    $display(":assert: (%0d == 5)", top_pkg::AW'(wide));
    $display(":assert: (%0d == 4)", $bits(top_pkg::AW'(wide)));
    $display(":assert: (%0d == 6)", top_pkg::AW'({wide[3:0], 2'b10}));
  end
endmodule
