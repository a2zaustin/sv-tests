// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/376


/*
:name: argument_signedness
:description: a formal argument has its declared signedness, not that of the actual
:tags: 13.5.1
:type: simulation elaboration parsing
*/
module top;
  logic [7:0] u;
  logic signed [7:0] s;

  function automatic bit negative(logic signed [7:0] v);
    return v < 0;
  endfunction

  function automatic bit never_negative(logic [7:0] v);
    return v < 0;
  endfunction

  initial begin
    u = 8'hfe;
    s = -2;
    $display(":assert: (%0d == 1)", negative(u));
    $display(":assert: (%0d == 0)", never_negative(s));
  end
endmodule
