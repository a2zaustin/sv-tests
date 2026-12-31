// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3031
// Based on https://github.com/aionhw/xezim/issues/2028
// Based on https://github.com/aionhw/xezim/issues/2384


/*
:name: select_out_of_range_read
:description: out-of-range and unknown select indices on 2-state and 4-state vectors
:tags: 11.5.1
:type: simulation elaboration parsing
*/
module top;
  bit   [7:0] two = 8'hff;
  logic [7:0] four = 8'hff;
  int idx = 10, base = 6;
  logic [3:0] unk = 4'bxxxx;
  logic [39:0] wide = 40'h01_0000_0003;

  initial begin
    $display(":assert: ('%b' == '0')", two[idx]);
    $display(":assert: ('%b' == '0')", two[unk]);
    $display(":assert: ('%b' == 'x')", four[idx]);
    $display(":assert: ('%b' == 'x')", four[unk]);
    $display(":assert: ('%b' == 'x')", four[wide]);
    // partly out of range
    $display(":assert: ('%b' == '0011')", two[base +: 4]);
    $display(":assert: ('%b' == 'xx11')", four[base +: 4]);
  end
endmodule
