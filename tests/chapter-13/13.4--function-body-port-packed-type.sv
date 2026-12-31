// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/262


/*
:name: function_body_port_packed_type
:description: an argument declared in the function body can add packed dimensions to a named type
:tags: 13.4
:type: simulation elaboration parsing
*/
module top;
  typedef logic [3:0] nibble_t;

  function automatic nibble_t [1:0] swap;
    input nibble_t [1:0] in;
    nibble_t t;
    begin
      t = in[0];
      swap[0] = in[1];
      swap[1] = t;
    end
  endfunction

  initial
    $display(":assert: ('%h' == 'a5')", swap(8'h5a));
endmodule
