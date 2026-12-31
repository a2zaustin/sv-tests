// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1039
// Based on https://github.com/aionhw/xezim/issues/125
// Based on https://github.com/aionhw/xezim/issues/1098


/*
:name: interconnect_nettype_array
:description: elements of an interconnect array take the net types of the ports they connect
:tags: 6.6.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
package nets_pkg;
  function automatic real sum (input real driver[]);
    sum = 0.0;
    foreach (driver[i])
      sum += driver[i];
  endfunction
  nettype real sum_net with sum;
endpackage

module logic_source (output wire logic o);
  assign o = 1'b1;
endmodule

module real_source import nets_pkg::*; #(parameter real V = 0.0) (output sum_net o);
  assign o = V;
endmodule

module logic_probe (input wire logic i, output logic seen);
  assign seen = i;
endmodule

module real_probe import nets_pkg::*; (input sum_net i, output real seen);
  assign seen = i;
endmodule

module top;
  interconnect bus [0:1];
  logic l;
  real r;

  logic_source s0 (bus[0]);
  logic_probe p0 (bus[0], l);
  real_source #(.V(1.5)) s1 (bus[1]);
  real_source #(.V(2.5)) s2 (bus[1]);
  real_probe p1 (bus[1], r);

  initial begin
    #1;
    $display(":assert: ('%b' == '1')", l);
    $display(":assert: (%f == 4.0)", r);
  end
endmodule
