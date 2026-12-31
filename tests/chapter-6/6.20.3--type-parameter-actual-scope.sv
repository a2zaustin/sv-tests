// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/591
// Based on https://github.com/aionhw/xezim-core/issues/485


/*
:name: type_parameter_actual_scope
:description: a type parameter value keeps the meaning it has where the instance is written
:tags: 6.20.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module leaf #(parameter type T = logic) (output int o);
  assign o = $bits(T);
endmodule

module mid #(parameter type T = logic) (output int o, output int s);
  logic [2:0] a;
  typedef struct packed { T member; logic [3:0] tail; } rec_t;
  leaf #(.T(T)) u0 (.o(o));
  // rec_t uses the T of this module, not the T of leaf
  leaf #(.T(rec_t)) u1 (.o(s));
endmodule

module top;
  logic [11:0] a;
  int o, s;
  mid #(.T(logic [$bits(a)-1:0])) u (.o(o), .s(s));

  initial begin
    #1;
    $display(":assert: (%0d == 12)", o);
    $display(":assert: (%0d == 16)", s);
  end
endmodule
