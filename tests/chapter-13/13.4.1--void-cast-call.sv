// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c13_tf.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: void_cast_call
:description: a void cast discards the return value of a function but keeps its side effects
:tags: 13.4.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int n;

  function automatic int bump(int by);
    n += by;
    return n;
  endfunction

  initial begin
    void'(bump(3));
    void'(bump(4));
    $display(":assert: (%0d == 7)", n);
  end
endmodule
