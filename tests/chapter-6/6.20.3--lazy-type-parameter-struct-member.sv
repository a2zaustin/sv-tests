// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/lazyverilog/LazyVerilog/issues/104
// Based on https://github.com/lazyverilog/LazyVerilog/issues/87


/*
:name: lazy_type_parameter_struct_member
:description: members of a port whose struct type is given by a type parameter
:tags: 6.20.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
package beat_pkg;
  typedef struct packed {
    logic [7:0] tag;
    logic       vld;
  } inner_t;
  typedef struct packed {
    inner_t      inner;
    logic [31:0] payload;
  } outer_t;
endpackage

module lane #(
  parameter type T = beat_pkg::outer_t
) (
  input  T            beat,
  output logic        hit,
  output logic [15:0] tag
);
  assign hit = beat.inner.vld;
  assign tag = beat.inner.tag;
endmodule

module top;
  typedef struct packed {
    logic [3:0] pad;
    struct packed {
      logic        vld;
      logic [11:0] tag;
    } inner;
  } other_t;

  beat_pkg::outer_t a;
  other_t b;
  logic a_hit, b_hit;
  logic [15:0] a_tag, b_tag;

  lane u_default (.beat(a), .hit(a_hit), .tag(a_tag));
  lane #(.T(other_t)) u_other (.beat(b), .hit(b_hit), .tag(b_tag));

  initial begin
    a = '0;
    a.inner.tag = 8'h5a;
    a.inner.vld = 1'b1;
    b = '0;
    b.inner.tag = 12'h123;
    #1;
    $display(":assert: (%0d == 1)", a_hit);
    $display(":assert: (%0d == 90)", a_tag);
    $display(":assert: (%0d == 0)", b_hit);
    $display(":assert: (%0d == 291)", b_tag);
  end
endmodule
