// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/273
// Based on https://github.com/aionhw/xezim-core/issues/275
// Based on https://github.com/aionhw/xezim-core/issues/420


/*
:name: generate_package_param_condition
:description: generate conditions reading members of an unpacked struct array parameter
:tags: 27.5
:type: simulation elaboration parsing
*/
package p;
  typedef struct packed {
    logic [1:0] variant;
    logic [3:0] lanes;
  } info_t;
  parameter info_t INFO [3] = '{'{2'd0, 4'd1}, '{2'd1, 4'd2}, '{2'd0, 4'd4}};
endpackage

module sub(output logic [2:0] r, c);
  for (genvar k = 0; k < 3; k++) begin : g
    if (p::INFO[k].variant == 0) begin : z
      assign r[k] = 1'b0;
    end else begin : n
      assign r[k] = 1'b1;
    end

    case (p::INFO[k].lanes)
      1, 4: begin : s
        assign c[k] = 1'b1;
      end
      default: begin : d
        assign c[k] = 1'b0;
      end
    endcase
  end
endmodule

module top;
  wire [2:0] r, c;

  sub u(.r(r), .c(c));

  initial begin
    #1;
    $display(":assert: (('%b' == '010') and ('%b' == '101'))", r, c);
  end
endmodule
