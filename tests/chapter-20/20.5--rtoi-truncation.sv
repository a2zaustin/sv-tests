// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c20_util.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: rtoi_truncation
:description: $rtoi truncates where a cast rounds
:tags: 20.5
:type: simulation elaboration parsing
*/
module top;
  initial begin
    $display(":assert: (%0d == 3)", $rtoi(3.9));
    $display(":assert: (%0d == -3)", $rtoi(-3.9));
    $display(":assert: (%0d == 4)", int'(3.9));
    $display(":assert: (%0d == -4)", int'(-3.5));
    $display(":assert: ('%h' == 'c000000000000000')", $realtobits(-2.0));
  end
endmodule
