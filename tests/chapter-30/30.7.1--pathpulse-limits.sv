// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/626


/*
:name: pathpulse_limits
:description: reject and error limits from a pathpulse specparam in a list
:tags: 30.7.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input a, output y);
  buf (y, a);
  specify
    specparam delay = 8, PATHPULSE$a$y = (3, 6);
    (a => y) = delay;
  endspecify
endmodule

module top;
  logic a;
  wire y;
  string s;

  cell_t u (a, y);
  always @(y) if ($time > 15) s = {s, $sformatf("%b", y)};

  initial begin
    a = 0;
    // below the reject limit: nothing
    #20 a = 1;
    #2 a = 0;
    #20 $display(":assert: ('%s' == '')", s);
    // between the limits: x
    a = 1;
    #4 a = 0;
    #20 $display(":assert: ('%s' == 'x0')", s);
    // from the error limit on: unchanged
    a = 1;
    #7 a = 0;
    #20 $display(":assert: ('%s' == 'x010')", s);
  end
endmodule
