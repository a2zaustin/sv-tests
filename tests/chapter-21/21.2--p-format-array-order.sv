// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/597
// Based on https://github.com/aionhw/xezim/issues/782


/*
:name: p_format_array_order
:description: %p prints unpacked arrays from the left bound to the right bound
:tags: 21.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef enum {RED, GRN, BLU} color_t;

  color_t down [2:0];
  color_t rows [][1:0];
  int count [color_t];

  // White space in the output of %p is not defined, so it is removed.
  initial begin
    down[2] = BLU;
    down[1] = GRN;
    down[0] = RED;
    rows = new[1];
    rows[0][1] = GRN;
    rows[0][0] = RED;
    count[RED] = 0;
    count[BLU] = 1;
    $display(":assert: ('''%p'''.replace(' ', '') == ''''{BLU,GRN,RED}''')", down);
    $display(":assert: ('''%p'''.replace(' ', '') == ''''{'{GRN,RED}}''')", rows);
    // An index locator returns a queue of the index type.
    $display(":assert: ('''%p'''.replace(' ', '') == ''''{BLU}''')",
             count.find_index with (item == 1));
  end
endmodule
