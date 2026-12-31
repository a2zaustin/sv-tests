// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2700


/*
:name: pla_async_plane
:description: asynchronous and-plane follows its inputs
:tags: 20.17
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic [1:3] a;
  logic [1:4] b;
  logic [1:3] mem [1:4];

  initial begin
    mem[1] = 3'b10?; // a[1] & ~a[2]
    mem[2] = 3'b??1; // a[3]
    mem[3] = 3'b0?0; // ~a[1] & ~a[3]
    mem[4] = 3'b???; // 1
    $async$and$plane(mem, {a[1], a[2], a[3]}, {b[1], b[2], b[3], b[4]});
    for (int i = 0; i < 8; i++) begin
      #10 a = i[2:0];
      #1 $display(":assert: ('%b' == '%b')", b,
                  {a[1] & ~a[2], a[3], ~a[1] & ~a[3], 1'b1});
    end
    $finish;
  end
endmodule
