// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/377
// Based on https://github.com/aionhw/xezim/issues/1212
// Based on https://github.com/aionhw/xezim/issues/3182


/*
:name: typedef_signed
:description: a typedef keeps the signedness of its type in nets, members, casts and typedef chains
:tags: 6.18
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module child (output int o);
  typedef logic signed [7:0] val_t;
  logic [7:0] raw = 8'hfb;
  assign o = val_t'(raw);
endmodule

module top;
  typedef logic [3:0] val_t;
  typedef logic signed [7:0] small_t;
  typedef small_t alias_t;
  typedef struct { small_t c; } rec_t;

  logic [7:0] raw = 8'hfb;
  wire alias_t w = raw;
  rec_t recs [2];
  int from_net, from_member, from_cast, from_child;

  child u (.o(from_child));

  assign from_net = w;
  assign from_cast = alias_t'(raw);

  initial begin
    recs[1].c = raw;
    from_member = recs[1].c;
    #1;
    $display(":assert: (%0d == -5)", from_net);
    $display(":assert: (%0d == 1)", w < 0);
    $display(":assert: (%0d == -5)", from_member);
    $display(":assert: (%0d == -5)", from_cast);
    $display(":assert: (%0d == -5)", from_child);
    $display(":assert: (%0d == 11)", val_t'(raw));
  end
endmodule
