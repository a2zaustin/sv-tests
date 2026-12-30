// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from slang (https://github.com/MikePopoloski/slang), tests/unittests/ast/CheckerTests.cpp
// Copyright (c) 2015-2026 Michael Popoloski, MIT license, see tests/LICENSE.slang


/*
:name: checker_window
:description: complex checker with context inference
:tags: 17.4 17.9
:unsynthesizable: 1
*/
typedef enum { cover_none, cover_all } coverage_level;

checker assert_window1 (
  logic test_expr,
  untyped start_event,
  untyped end_event,
  event clock = $inferred_clock,
  logic reset = $inferred_disable,
  string error_msg = "violation",
  coverage_level clevel = cover_all
);
  default clocking @clock; endclocking
  default disable iff reset;
  bit window = 1'b0, next_window = 1'b1;

  always_comb begin
    if (reset || (window && end_event))
      next_window = 1'b0;
    else if (!window && start_event)
      next_window = 1'b1;
    else
      next_window = window;
  end

  always_ff @clock
    window <= next_window;

  property p_window;
    start_event && !window |=> test_expr[+] ##0 end_event;
  endproperty

  a_window: assert property (p_window) else $error(error_msg);

  generate if (clevel != cover_none) begin : cover_b
    cover_window_open: cover property (start_event && !window)
      $display("window_open covered");
    cover_window: cover property (
      start_event && !window
      ##1 (!end_event && window) [*]
      ##1 end_event && window
    ) $display("window covered");
  end : cover_b
  endgenerate
endchecker : assert_window1

module top;
  logic clk, rst, a, b, c;
  default clocking @(posedge clk); endclocking
  default disable iff rst;
  assert_window1 check(a, b, c);
endmodule
