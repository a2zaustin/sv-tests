// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1274


/*
:name: assignment_pattern_reads_target
:description: assignment pattern whose items read the variable being assigned
:tags: 10.9
:type: simulation elaboration parsing
*/
module top;
  typedef struct { int x; int y; } pt_t;
  pt_t s = '{1, 2};
  int a[3] = '{10, 20, 30};

  initial begin
    s = '{s.y, s.x};
    a = '{a[2], a[0], a[1]};
    $display(":assert: ([%0d, %0d] == [2, 1])", s.x, s.y);
    $display(":assert: ([%0d, %0d, %0d] == [30, 10, 20])", a[0], a[1], a[2]);
  end
endmodule
