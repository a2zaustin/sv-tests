// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1872


/*
:name: nonblocking_with_later_blocking
:description: nonblocking update applied after later blocking assignments to the same variable
:tags: 10.4.2
:type: simulation elaboration parsing
*/
module top;
  logic [7:0] v = 8'h00;
  logic [7:0] q = 8'h00;

  initial begin
    // only bit 0 is updated in the NBA region
    v[0] <= 1'b1;
    v[7:4] = 4'hf;
    // the scheduled value equals the value at scheduling time
    q <= 8'h00;
    q = 8'hff;
    $display(":assert: ('%h %h' == 'f0 ff')", v, q);
    #1 $display(":assert: ('%h %h' == 'f1 00')", v, q);
  end
endmodule
