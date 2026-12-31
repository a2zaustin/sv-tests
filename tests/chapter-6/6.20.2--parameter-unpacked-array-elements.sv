// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1404
// Based on https://github.com/aionhw/xezim/issues/660
// Based on https://github.com/aionhw/xezim-core/issues/158


/*
:name: parameter_unpacked_array_elements
:description: elements of an unpacked array parameter in constant expressions of an instance
:tags: 6.20.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module leaf #(parameter int A [2] = '{7, 9}) (output int o);
  localparam int LAST = A[1];
  logic [LAST-1:0] data;
  assign o = $bits(data);
endmodule

module mid #(parameter int A [2] = '{1, 2}) (output int o);
  leaf #(.A(A)) u (.o(o));
endmodule

module top;
  int o0, o1, o2, o3;

  leaf u0 (.o(o0));
  leaf #(.A('{3, 5})) u1 (.o(o1));
  mid #(.A('{4, 6})) u2 (.o(o2));

  if (1) begin : gen
    localparam int L [2] = '{10, 11};
    leaf #(.A(L)) u3 (.o(o3));
  end

  initial begin
    #1;
    $display(":assert: (%0d == 9)", o0);
    $display(":assert: (%0d == 5)", o1);
    $display(":assert: (%0d == 6)", o2);
    $display(":assert: (%0d == 11)", o3);
  end
endmodule
