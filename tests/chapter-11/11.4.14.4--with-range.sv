// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1197


/*
:name: stream_with_range
:description: with expression selecting array elements in packing and unpacking streams
:tags: 11.4.14.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit [7:0] a[4] = '{8'h11, 8'h22, 8'h33, 8'h44};
  bit [7:0] b[4] = '{default: 8'h99};
  bit [7:0] one;
  bit [15:0] r;
  int lo = 1, hi = 2;

  initial begin
    r = {>> {a with [lo:hi]}};
    $display(":assert: ('%h' == '2233')", r);
    r = {<< 8 {a with [lo:hi]}};
    $display(":assert: ('%h' == '3322')", r);
    r = {>> {a with [2 +: 2]}};
    $display(":assert: ('%h' == '3344')", r);
    one = {>> {a with [3]}};
    $display(":assert: ('%h' == '44')", one);
    // elements outside the range keep their value
    {>> {b with [lo:hi]}} = 16'h5566;
    $display(":assert: ('%h%h%h%h' == '99556699')", b[0], b[1], b[2], b[3]);
  end
endmodule
