// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2258
// Based on https://github.com/aionhw/xezim/issues/2026


/*
:name: shift_op_large_count
:description: shift counts wider than 32 bits and not smaller than the operand width
:tags: 11.4.10
:type: simulation elaboration parsing
*/
module top;
  logic [2:0] u = 3'b111;
  logic [63:0] u64 = 64'hffff_ffff_ffff_ffff;
  logic signed [7:0] s = -8'sd4;
  logic [36:0] n = 37'h18_0000_0000;
  logic [6:0] n64 = 7'd64;
  logic [2:0] r;
  logic [63:0] r64;
  logic signed [7:0] rs;

  initial begin
    r = u <<< n;
    $display(":assert: ('%b' == '000')", r);
    r = u >> n;
    $display(":assert: ('%b' == '000')", r);
    r64 = u64 << n64;
    $display(":assert: ('%h' == '0000000000000000')", r64);
    r64 = u64 >>> n64;
    $display(":assert: ('%h' == '0000000000000000')", r64);
    rs = s >>> n;
    $display(":assert: (%0d == -1)", rs);
  end
endmodule
