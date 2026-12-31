// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/757
// Based on https://github.com/aionhw/xezim/issues/1910


/*
:name: swrite_string_function
:description: a call that returns a string is written as text
:tags: 21.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
package p;
  function automatic string mk(int i);
    return i ? "second" : "first";
  endfunction
endpackage

class C;
  function string get();
    string s;
    $swrite(s, p::mk(0), "|", p::mk(1));
    return s;
  endfunction
endclass

module top;
  C c;
  string s;

  initial begin
    c = new;
    $swrite(s, p::mk(1));
    $display(":assert: ('%s' == 'second')", s);
    $display(":assert: ('%s' == 'first|second')", c.get());
  end
endmodule
