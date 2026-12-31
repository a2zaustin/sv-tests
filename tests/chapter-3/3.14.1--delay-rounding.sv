// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/21
// Based on https://github.com/aionhw/xezim/issues/2348


/*
:name: delay_rounding
:description: each delay is rounded to the time precision of the module that contains it
:tags: 3.14.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`timescale 1ns/1ps
module fine (output realtime t);
  initial begin
    #2.75;
    t = $realtime;
  end
endmodule

`timescale 1ns/100ps
module coarse (output realtime t1, output realtime t2);
  initial begin
    #2.75;       // rounds to 2.8
    t1 = $realtime;
    #1.04;       // rounds to 1.0, the remainder is not accumulated
    #1.04;
    t2 = $realtime;
  end
endmodule

`timescale 1ns/1ps
module top;
  realtime tf, tc1, tc2;
  fine u_fine (.t(tf));
  coarse u_coarse (.t1(tc1), .t2(tc2));

  initial begin
    #10;
    $display(":assert: (%0.3f == 2.75)", tf);
    $display(":assert: (%0.3f == 2.8)", tc1);
    $display(":assert: (%0.3f == 4.8)", tc2);
  end
endmodule
