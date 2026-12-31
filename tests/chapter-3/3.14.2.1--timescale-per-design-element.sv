// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1632
// Based on https://github.com/aionhw/xezim/issues/186


/*
:name: timescale_per_design_element
:description: the timescale directive in effect at a design element sets the unit of its delays
:tags: 3.14.2.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`timescale 1ns/1ps
module unit_1ns (output bit done);
  initial #5 done = 1;
endmodule

`timescale 10ns/1ns
module unit_10ns (output bit done);
  initial #5 done = 1;
endmodule

`timescale 1ps/1ps
module top;
  bit d1, d10;
  realtime t1, t10;
  unit_1ns u1 (.done(d1));
  unit_10ns u10 (.done(d10));

  initial begin
    wait (d1);
    t1 = $realtime;
  end

  initial begin
    wait (d10);
    t10 = $realtime;
  end

  initial begin
    #60000;
    $display(":assert: (%0.0f == 5000)", t1);
    $display(":assert: (%0.0f == 50000)", t10);
  end
endmodule
