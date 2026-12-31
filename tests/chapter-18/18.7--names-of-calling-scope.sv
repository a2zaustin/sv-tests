// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/701
// Based on https://github.com/aionhw/xezim/issues/1022
// Based on https://github.com/aionhw/xezim/issues/1982


/*
:name: random_18_7_names_of_calling_scope
:description: in-line constraints use arrays and structures of the calling scope
:tags: 18.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
typedef struct {
  bit [7:0] addr;
} request_t;

class config_t;
  bit [2:0] held[] = '{2, 3, 4};
endclass

class item;
  rand bit [2:0] rd;
  rand bit [7:0] a;
endclass

class runner;
  config_t cfg = new;
  bit [2:0] own[] = '{0, 1};

  function int run(item it, request_t rq);
    bit [2:0] q[$];
    q = '{5, 6};
    return it.randomize() with {
      foreach (own[i]) rd != own[i];
      foreach (cfg.held[i]) rd != cfg.held[i];
      foreach (q[i]) rd != q[i];
      a == rq.addr;
    };
  endfunction
endclass

module top;
  runner r = new;
  item o = new;
  request_t rq;
  int ok;

  initial begin
    rq.addr = 8'd123;
    ok = r.run(o, rq);
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 7)", o.rd);
    $display(":assert: (%0d == 123)", o.a);
  end
endmodule
