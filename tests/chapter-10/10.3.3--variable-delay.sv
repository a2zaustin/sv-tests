// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1289


/*
:name: cont_assign_variable_delay
:description: continuous assignment delay given by a variable, with inertial filtering
:tags: 10.3.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic a = 0;
  int d = 3;
  wire w;
  assign #(d) w = a;

  initial begin
    #10 d = 6;
    a = 1;
    #5 $display(":assert: ('%b' == '0')", w);
    #2 $display(":assert: ('%b' == '1')", w);
    #3 d = 2;
    a = 0;
    #1 $display(":assert: ('%b' == '1')", w);
    #2 $display(":assert: ('%b' == '0')", w);
    // a pulse shorter than the delay does not propagate
    #7 d = 5;
    a = 1;
    #2 a = 0;
    #4 $display(":assert: ('%b' == '0')", w);
    #4 $display(":assert: ('%b' == '0')", w);
  end
endmodule
