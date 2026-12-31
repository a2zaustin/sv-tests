// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/lazyverilog/LazyVerilog/issues/415


/*
:name: lazy_nested_implication_sets
:description: implication and if-else constraint sets nested in an implication set
:tags: 18.5.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class txn;
  rand bit fast;
  rand bit read;
  rand bit [3:0] len;
  rand bit [3:0] gap;
  constraint k {
    fast == 1;
    read == 1;
    fast -> {
      read -> {
        len == 4'd5;
      }
      if (!read) {
        gap == 4'd9;
      } else {
        gap == 4'd3;
      }
    }
  }
endclass

module top;
  initial begin
    txn t;
    int ok;
    t = new;
    ok = t.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 5)", t.len);
    $display(":assert: (%0d == 3)", t.gap);
  end
endmodule
