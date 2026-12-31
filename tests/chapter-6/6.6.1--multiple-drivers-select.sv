// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1062
// Based on https://github.com/aionhw/xezim/issues/3102
// Based on https://github.com/aionhw/xezim/issues/1395


/*
:name: multiple_drivers_select
:description: drivers of the same element or bit of a net are resolved together
:tags: 6.6.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module child (output wire [1:0] q);
  wire [1:0] n;
  assign n[0] = 1'b1;
  assign n[0] = 1'bz;
  assign n[1] = 1'bz;
  assign n[1] = 1'b1;
  assign q = n;
endmodule

module top;
  logic en = 0;
  wire [1:0][3:0] v;
  wire u [2];
  wire [1:0] q;

  // element of a packed array net
  assign v[1] = en ? 4'h3 : 4'bz;
  assign v[1] = en ? 4'bz : 4'hc;

  // elements of an unpacked array net
  assign u[0] = 1'b1;
  assign u[0] = 1'b0;
  assign u[1] = 1'bz;
  assign u[1] = 1'b0;

  child c (.q(q));

  initial begin
    #1;
    $display(":assert: ('%b' == '1100zzzz')", v);
    $display(":assert: ('%b' == 'x')", u[0]);
    $display(":assert: ('%b' == '0')", u[1]);
    $display(":assert: ('%b' == '11')", q);
    en = 1;
    #1;
    $display(":assert: ('%b' == '0011zzzz')", v);
  end
endmodule
