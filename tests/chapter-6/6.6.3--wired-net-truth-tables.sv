// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1395
// Based on https://github.com/aionhw/xezim/issues/1638


/*
:name: wired_net_truth_tables
:description: resolution of two drivers on wand, triand, wor and trior nets
:tags: 6.6.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  // all 16 combinations of two driver values, in the order 0, 1, x, z
  logic [15:0] a = 16'b0000_1111_xxxx_zzzz;
  logic [15:0] b = 16'b01xz_01xz_01xz_01xz;
  wand   [15:0] w_and;
  triand [15:0] t_and;
  wor    [15:0] w_or;
  trior  [15:0] t_or;

  assign w_and = a;
  assign w_and = b;
  assign t_and = a;
  assign t_and = b;
  assign w_or = a;
  assign w_or = b;
  assign t_or = a;
  assign t_or = b;

  initial begin
    #1;
    $display(":assert: ('%b' == '000001x10xxx01xz')", w_and);
    $display(":assert: ('%b' == '000001x10xxx01xz')", t_and);
    $display(":assert: ('%b' == '01x01111x1xx01xz')", w_or);
    $display(":assert: ('%b' == '01x01111x1xx01xz')", t_or);
  end
endmodule
