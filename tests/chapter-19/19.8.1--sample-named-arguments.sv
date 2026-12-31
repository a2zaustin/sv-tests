// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1707


/*
:name: g_covergroup_sample_named_arguments
:description: an overridden sample method accepts named and omitted arguments
:tags: 19.8.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  covergroup cg with function sample(int a = 1, int b = 2);
    option.per_instance = 1;
    cpa: coverpoint a { bins one = {1}; bins four = {4}; bins five = {5}; bins six = {6}; }
    cpb: coverpoint b { bins two = {2}; bins five = {5}; }
  endgroup

  cg named = new;
  cg omitted = new;
  int hits;

  initial begin
    named.sample(.b(5), .a(4));
    named.sample(.b(2), .a(6));
    // a takes its default
    omitted.sample(, 5);
    omitted.sample(.b(5));
    $display(":assert: (%0.2f == 50.0)", named.cpa.get_inst_coverage());
    $display(":assert: (%0.2f == 100.0)", named.cpb.get_inst_coverage());
    $display(":assert: (%0.2f == 25.0)", omitted.cpa.get_inst_coverage());
    $display(":assert: (%0.2f == 50.0)", omitted.cpb.get_inst_coverage());
  end
endmodule
