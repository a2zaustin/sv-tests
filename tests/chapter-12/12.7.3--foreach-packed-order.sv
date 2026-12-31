// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1331
// Based on https://github.com/aionhw/xezim/issues/1816


/*
:name: foreach_packed_order
:description: foreach walks unpacked and packed dimensions from the left bound to the right bound
:tags: 12.7.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit [1:0][2:1] b [5:4];
  string order;

  initial begin
    order = "";
    foreach (b[q, r, s]) order = {order, $sformatf("%0d%0d%0d ", q, r, s)};
    $display(":assert: ('%s' == '512 511 502 501 412 411 402 401 ')", order);
  end
endmodule
