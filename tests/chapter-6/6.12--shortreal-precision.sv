// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1463
// Based on https://github.com/aionhw/xezim/issues/1687


/*
:name: shortreal_precision
:description: a shortreal holds only single precision values
:tags: 6.12
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef struct { shortreal m; } box_t;
  localparam shortreal P = 16777216.25;

  real source = 16777216.25;
  shortreal v;
  shortreal a [2];
  box_t s;

  initial begin
    v = source;
    a[1] = source;
    s.m = source;
    $display(":assert: (%0d == 1)", v == 16777216.0);
    $display(":assert: (%0d == 1)", a[1] == 16777216.0);
    $display(":assert: (%0d == 1)", s.m == 16777216.0);
    $display(":assert: (%0d == 1)", P == 16777216.0);
    $display(":assert: ('%h' == '4b800000')", $shortrealtobits(v));
  end
endmodule
