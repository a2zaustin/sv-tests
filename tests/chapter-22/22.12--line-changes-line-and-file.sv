// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c22_dir.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: line_changes_line_and_file
:description: the line directive sets the values of __LINE__ and __FILE__ for the following line
:tags: 22.12
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int line;
  string file;

  initial begin
`line 500 "renamed.sv" 0
    line = `__LINE__;
    file = `__FILE__;
    $display(":assert: (%0d == 500)", line);
    $display(":assert: ('%s' == 'renamed.sv')", file);
  end
endmodule
