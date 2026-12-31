// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/76


/*
:name: localparam_class_chain
:description: class localparams computed through parameters of the extended class
:tags: 6.20.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class base #(int P = 0);
  localparam int LP = P;
endclass

class derived #(int Q = 0) extends base #(Q + 1);
  localparam int LD = LP * 2;
  static function int sum ();
    return LP + LD;
  endfunction
endclass

module top;
  initial begin
    $display(":assert: (%0d == 12)", derived#(11)::LP);
    $display(":assert: (%0d == 24)", derived#(11)::LD);
    $display(":assert: (%0d == 6)", derived#(1)::sum());
  end
endmodule
