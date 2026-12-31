// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1461
// Based on https://github.com/aionhw/xezim/issues/1677
// Based on https://github.com/aionhw/xezim-core/issues/615


/*
:name: typename_declared_types
:description: $typename of typed parameters, arrays and structures
:tags: 20.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
package pk;
  typedef struct {
    bit v;
  } inner_t;

  typedef struct {
    inner_t sub;
  } outer_t;
endpackage

module child #(parameter int N = 1) ();
  localparam logic [N*2-1:0] M = '1;

  initial $display(":assert: ('%s'.replace(' ', '') == 'logic[5:0]')", $typename(M));
endmodule

module top;
  parameter int N = 2;
  parameter real PR = 1.5;

  typedef struct {
    bit A;
    bit B;
  } AB_t;

  AB_t AB [10];
  int md [2][3];
  int unsigned iu;
  int signed is;
  pk::outer_t po;

  child #(.N(3)) u();

  // White space is removed before the comparison.
  initial begin
    $display(":assert: ('%s' == 'real')", $typename(PR));
    $display(":assert: ('%s' == 'int')", $typename(is));
    $display(":assert: ('%s' == 'int unsigned')", $typename(iu));
    $display(":assert: ('%s'.replace(' ', '') == 'int$[0:1][0:2]')", $typename(md));
    $display(":assert: ('%s'.replace(' ', '') == 'struct{bitA;bitB;}top.AB_t$[0:9]')", $typename(AB));
    $display(":assert: ('%s'.replace(' ', '') == 'struct{struct{bitv;}pk::inner_tsub;}pk::outer_t')",
             $typename(po));
  end
endmodule
