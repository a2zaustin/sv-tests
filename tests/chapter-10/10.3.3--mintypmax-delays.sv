// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1871


/*
:name: cont_assign_mintypmax_delays
:description: min:typ:max delays on continuous assignments
:tags: 10.3.3
*/
module top(input a, output y1, output y2, output y3);
  assign #(1:2:3) y1 = a;
  assign #(1:2:3, 4:5:6) y2 = a;
  assign #(1:2:3, 4:5:6, 7:8:9) y3 = a;
endmodule
