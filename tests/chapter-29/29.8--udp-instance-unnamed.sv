// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/79
// Based on https://github.com/aionhw/xezim/issues/44


/*
:name: udp_instance_unnamed
:description: unnamed udp instances with strengths, delays and lists
:tags: 29.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
primitive inv (o, i);
  output o;
  input i;
  table
    0 : 1;
    1 : 0;
  endtable
endprimitive

module top;
  logic a;
  wire y1, y2, y3, y4;

  inv #2 (y1, a);
  inv (strong0, weak1) #(2, 6) (y2, a), (y3, a);
  inv #2 u4 (y4, a);

  initial begin
    a = 0;
    #20;
    $display(":assert: ('%b' == '1111')", {y1, y2, y3, y4});
    $display(":assert: ('%v' == 'We1')", y2);
    a = 1;
    #1 $display(":assert: ('%b' == '1111')", {y1, y2, y3, y4});
    #2 $display(":assert: ('%b' == '0110')", {y1, y2, y3, y4});
    #4 $display(":assert: ('%b' == '0000')", {y1, y2, y3, y4});
    $display(":assert: ('%v' == 'St0')", y3);
  end
endmodule
