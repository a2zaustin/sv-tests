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
:name: class_interface_multiple_extends
:description: an interface class inherits the methods and parameters of all its base interface classes
:tags: 8.26.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  interface class ia;
    localparam int KA = 10;
    pure virtual function int fa();
  endclass

  interface class ib;
    localparam int KB = 20;
    pure virtual function int fb();
  endclass

  interface class iab extends ia, ib;
  endclass

  class impl implements iab;
    virtual function int fa();
      return iab::KA + 1;
    endfunction

    virtual function int fb();
      return iab::KB + 1;
    endfunction
  endclass

  impl o;
  iab hab;
  ia ha;
  ib hb;
  int ok;

  initial begin
    o = new;
    hab = o;
    ha = hab;
    ok = $cast(hb, ha);
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 11)", ha.fa());
    $display(":assert: (%0d == 21)", hb.fb());
  end
endmodule
