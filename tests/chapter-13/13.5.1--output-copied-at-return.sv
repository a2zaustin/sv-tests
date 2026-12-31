// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c13_tf.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: output_copied_at_return
:description: an output argument is copied to the actual only when the task returns
:tags: 13.5.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int x, during;

  task automatic late(output int o);
    o = 1;
    #2 o = 2;
  endtask

  initial begin
    x = 9;
    fork
      late(x);
      #1 during = x;
    join
    $display(":assert: (%0d == 9)", during);
    $display(":assert: (%0d == 2)", x);
  end
endmodule
