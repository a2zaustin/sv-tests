// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1713


/*
:name: class_interface_handle_randomize
:description: randomize called through an interface class handle randomizes the implementing object
:tags: 8.26.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  interface class ifc;
    pure virtual function int get();
  endclass

  class impl implements ifc;
    rand bit [7:0] v;
    int posts;
    constraint fixed { v == 8'd77; }

    virtual function int get();
      return v;
    endfunction

    function void post_randomize();
      posts++;
    endfunction
  endclass

  impl o;
  ifc h;
  int ok;

  initial begin
    o = new;
    h = o;
    ok = h.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 77)", h.get());
    $display(":assert: (%0d == 1)", o.posts);
  end
endmodule
