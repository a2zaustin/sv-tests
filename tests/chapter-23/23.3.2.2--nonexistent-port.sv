// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2160


/*
:name: named_connection_nonexistent_port
:description: named connection to a missing port inside a generate block
:tags: 23.3.2.2
:should_fail_because: the instantiated module has no port with the given name
*/
module sub(input a, output y);
  assign y = a;
endmodule

module top(input a, output y);
  wire z;

  if (1) begin : g
    sub u(.a(a), .y(y), .nosuch(z));
  end
endmodule
