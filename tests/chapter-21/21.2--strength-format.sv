// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/25


/*
:name: strength_format
:description: %v displays the strength and value of scalar nets
:tags: 21.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  wire st = 1'b1;
  wire (pull1, strong0) pu = 1'b1;
  wire (strong1, weak0) we = 1'b0;
  wire (strong1, highz0) hi = 1'b0;
  supply0 su;

  initial begin
    #1;
    $display(":assert: ('%v' == 'St1')", st);
    $display(":assert: ('%v' == 'Pu1')", pu);
    $display(":assert: ('%v' == 'We0')", we);
    $display(":assert: ('%v' == 'HiZ')", hi);
    $display(":assert: ('%v' == 'Su0')", su);
  end
endmodule
