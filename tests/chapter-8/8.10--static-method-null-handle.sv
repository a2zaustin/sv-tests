// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/953
// Based on https://github.com/aionhw/xezim/issues/2176
// Based on https://github.com/aionhw/xezim/issues/2792


/*
:name: class_static_method_null_handle
:description: a static method can be called through a null handle
:tags: 8.10
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class counter;
    static int n;

    static function int next();
      n++;
      return n;
    endfunction

    static function counter none();
      return null;
    endfunction
  endclass

  class user;
    counter c;

    function int run();
      return c.next();
    endfunction
  endclass

  counter h;
  counter arr[2];
  user u;
  int r0, r1, r2, r3;

  initial begin
    u = new;
    r0 = h.next();
    r1 = arr[1].next();
    r2 = u.run();
    r3 = counter::none().next();
    $display(":assert: (%0d == 1)", h == null);
    $display(":assert: (%0d == 1)", r0);
    $display(":assert: (%0d == 2)", r1);
    $display(":assert: (%0d == 3)", r2);
    $display(":assert: (%0d == 4)", r3);
  end
endmodule
