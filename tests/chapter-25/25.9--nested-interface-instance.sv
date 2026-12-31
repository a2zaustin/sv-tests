// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/570
// Based on https://github.com/aionhw/xezim/issues/612


/*
:name: virtual_interface_nested_instance
:description: virtual interface assigned instances nested in another interface
:tags: 25.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
interface leaf_if;
  logic [7:0] d;
endinterface

interface outer_if;
  leaf_if leaf();
  leaf_if arr[2]();
endinterface

module top;
  outer_if o1(), o2();
  virtual leaf_if v, w;

  initial begin
    v = o1.leaf;
    w = o2.arr[1];
    v.d = 8'h5a;
    w.d = 8'hc3;
    $display(":assert: (('%h' == '5a') and ('%h' == 'c3'))", o1.leaf.d, o2.arr[1].d);
    $display(":assert: (('%h' == 'xx') and ('%h' == 'xx'))", o2.leaf.d, o1.arr[1].d);
    $display(":assert: ((%0d == 1) and (%0d == 0))", v == o1.leaf, v == o2.leaf);
    o1.leaf.d = 8'h11;
    $display(":assert: ('%h' == '11')", v.d);
  end
endmodule
