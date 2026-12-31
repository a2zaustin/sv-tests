// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c31_tc.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: timing_check_in_procedure
:description: a timing check cannot appear in procedural code
:tags: 31.2
:should_fail_because: timing checks are only allowed in specify blocks
*/
module top(input clk, input d);
  reg notifier;
  initial $setup(d, posedge clk, 3, notifier);
endmodule
