// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2799
// Based on https://github.com/aionhw/xezim/issues/1562
// Based on https://github.com/aionhw/xezim/issues/1764


/*
:name: p_format_class_property
:description: %p of properties reached through a class handle
:tags: 21.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef enum {RED, GRN} color_t;

  class C #(type T = int);
    typedef struct {
      string s;
      T v;
    } item_t;

    item_t item;
    T e;
    string row [2][2];
  endclass

  C #(color_t) c;

  // White space in the output of %p is not defined, so it is removed.
  initial begin
    c = new;
    c.e = GRN;
    c.item.s = "txt";
    c.item.v = GRN;
    c.row = '{'{"p0", "p1"}, '{"p2", "p3"}};
    $display(":assert: ('%p'.strip() == 'GRN')", c.e);
    $display(":assert: ('%p'.strip() == '\"txt\"')", c.item.s);
    $display(":assert: ('''%p'''.replace(' ', '') == ''''{s:\"txt\",v:GRN}''')", c.item);
    $display(":assert: ('''%p'''.replace(' ', '') == ''''{\"p2\",\"p3\"}''')", c.row[1]);
  end
endmodule
