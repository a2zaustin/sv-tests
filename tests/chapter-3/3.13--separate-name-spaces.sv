// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_package_module_same_name.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: separate_name_spaces
:description: a package, a module and a text macro may share one name because they are in different name spaces
:tags: 3.13
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`define foo 30

package foo;
  int count = 10;
endpackage

module foo (output int o);
  assign o = 20;
endmodule

module top;
  int o;
  foo u_foo (.o(o));

  initial begin
    #1;
    $display(":assert: (%0d == 10)", foo::count);
    $display(":assert: (%0d == 20)", o);
    $display(":assert: (%0d == 30)", `foo);
  end
endmodule
