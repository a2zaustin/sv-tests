// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/498


/*
:name: a_type_parameter_in_body
:description: type parameters declared in a module body, a package and a class body have the declared type
:tags: 6.20.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
package p;
  parameter type P_T = logic [3:0];
  P_T pv;
endpackage

class c;
  parameter type C_T = logic [5:0];
  C_T cv;
endclass

module child (output int w_type, output int w_var);
  parameter type M_T = logic [7:0];
  M_T mv;
  assign w_type = $bits(M_T);
  assign w_var = $bits(mv);
endmodule

module top;
  int w_type, w_var;
  c obj;
  child u (.w_type(w_type), .w_var(w_var));

  initial begin
    obj = new;
    #1;
    $display(":assert: (%0d == 8)", w_type);
    $display(":assert: (%0d == 8)", w_var);
    $display(":assert: (%0d == 4)", $bits(p::P_T));
    $display(":assert: (%0d == 4)", $bits(p::pv));
    $display(":assert: (%0d == 6)", $bits(obj.cv));
  end
endmodule
