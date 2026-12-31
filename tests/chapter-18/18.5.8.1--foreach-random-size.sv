// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/255
// Based on https://github.com/aionhw/xezim/issues/298
// Based on https://github.com/aionhw/xezim/issues/299


/*
:name: random_18_5_8_1_foreach_random_size
:description: foreach constraint over a dynamic array whose size is random too
:tags: 18.5.8.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class packet;
  rand bit [3:0] len;
  rand bit [7:0] data[];
  constraint c_len { len inside {[1:6]}; data.size() == len; }
  constraint c_data { foreach (data[i]) if (i > 0) data[i] == data[i-1] + 1; }
endclass

module top;
  packet o = new;
  int ok, bad;

  initial begin
    repeat (5) begin
      ok += o.randomize();
      if (o.data.size() != o.len || !(o.len inside {[1:6]})) bad++;
    end
    $display(":assert: (%0d == 5)", ok);
    $display(":assert: (%0d == 0)", bad);
    ok = o.randomize() with { len == 4; data[0] == 250; };
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 4)", o.data.size());
    $display(":assert: (%0d == 250)", o.data[0]);
    $display(":assert: (%0d == 251)", o.data[1]);
    $display(":assert: (%0d == 252)", o.data[2]);
    $display(":assert: (%0d == 253)", o.data[3]);
  end
endmodule
