// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c13_tf.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: parameterized_function
:description: static methods of a parameterized class act as parameterized functions
:tags: 13.8
:type: simulation elaboration parsing
*/
module top;
  virtual class Bits #(parameter int N = 2);
    static function logic [N-1:0] ones();
      return '1;
    endfunction
    static function int scale(int v);
      return v * N;
    endfunction
  endclass

  initial begin
    $display(":assert: (%0d == 15)", Bits#(5)::scale(3));
    $display(":assert: (%0d == 6)", Bits#()::scale(3));
    $display(":assert: ('%b' == '11111')", Bits#(5)::ones());
  end
endmodule
