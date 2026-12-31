// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1812
// Based on https://github.com/aionhw/xezim/issues/1819
// Based on https://github.com/aionhw/xezim/issues/1822


/*
:name: signed_struct_members
:description: values stored in signed structure members are converted to the member type
:tags: 6.11.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef struct { byte b; shortint s [2]; int i; } rec_t;
  class holder;
    rec_t d;
    rec_t q [$];
  endclass

  function automatic rec_t make ();
    rec_t r;
    r.b = 9'h1ff;
    r.s[1] = 17'h1fffe;
    r.i = 33'h1_ffff_fffd;
    return r;
  endfunction

  function automatic void fill (output rec_t o);
    o = make();
  endfunction

  holder h = new;
  rec_t from_call, from_output;
  rec_t empty;

  initial begin
    h.d.b = 9'h1ff;
    h.d.s[1] = 17'h1fffe;
    h.q.push_back(empty);
    h.q[0].s[1] = 17'h1fffe;
    from_call = make();
    fill(from_output);
    $display(":assert: (%0d == -1)", h.d.b);
    $display(":assert: (%0d == -2)", h.d.s[1]);
    $display(":assert: (%0d == -2)", h.q[0].s[1]);
    $display(":assert: (%0d == -1)", from_call.b);
    $display(":assert: (%0d == -2)", from_call.s[1]);
    $display(":assert: (%0d == -3)", from_call.i);
    $display(":assert: (%0d == -1)", from_output.b);
    $display(":assert: (%0d == 1)", from_output.i < 0);
  end
endmodule
