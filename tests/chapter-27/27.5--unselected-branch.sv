// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1374
// Based on https://github.com/aionhw/xezim/issues/2246


/*
:name: unselected_generate_branch
:description: names in a generate branch that is not selected are not elaborated
:tags: 27.5
*/
module sub(input a, output y);
  assign y = a;
endmodule

module top #(parameter bit FULL = 0)(input a, output y);
  if (FULL) begin : g
    sub u(.a(a), .missing(y));
  end else begin : n
    sub u(.a(a), .y(y));
  end
endmodule
