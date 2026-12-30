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
:name: checker_window_sequence
:description: complex checker with sequence arguments and a function
:tags: 17.8 17.9
:unsynthesizable: 1
*/
typedef enum { cover_none, cover_all } coverage_level;

checker assert_window2 (
  logic test_expr,
  sequence start_event,
  sequence end_event,
  event clock = $inferred_clock,
  logic reset = $inferred_disable,
  string error_msg = "violation",
  coverage_level clevel = cover_all
);
  default clocking @clock; endclocking
  default disable iff reset;
  bit window = 0;
  let start_flag = start_event.triggered;
  let end_flag = end_event.triggered;

  function bit next_window (bit win);
    if (reset || (win && end_flag))
      return 1'b0;
    if (!win && start_flag)
      return 1'b1;
    return win;
  endfunction

  always_ff @clock
    window <= next_window(window);

  property p_window;
    start_flag && !window |=> test_expr[+] ##0 end_flag;
  endproperty

  a_window: assert property (p_window) else $error(error_msg);

  generate if (clevel != cover_none) begin : cover_b
    cover_window_open: cover property (start_flag && !window)
      $display("window_open covered");
    cover_window: cover property (
      start_flag && !window
      ##1 (!end_flag && window) [*]
      ##1 end_flag && window
    ) $display("window covered");
  end : cover_b
  endgenerate
endchecker : assert_window2

module top;
  logic clk, rst, a, b, c;
  default clocking @(posedge clk); endclocking
  default disable iff rst;

  sequence start_seq;
    @(posedge clk) b ##1 !b;
  endsequence

  sequence end_seq;
    @(posedge clk) c ##1 !c;
  endsequence

  assert_window2 check(a, start_seq, end_seq);
endmodule
