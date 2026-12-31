// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/806


/*
:name: j_cast_to_interface_class
:description: $cast from an object handle to an interface class variable
:tags: 8.26.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
interface class Flyable;
  pure virtual function int fly();
endclass

interface class Floatable;
  pure virtual function int float();
endclass

class Vehicle;
endclass

class Plane extends Vehicle implements Flyable;
  virtual function int fly();
    return 7;
  endfunction
endclass

module top;
  Vehicle v;
  Plane p;
  Flyable fly;
  Floatable boat;
  int implemented, missing;

  initial begin
    p = new;
    v = p;
    implemented = $cast(fly, v);
    missing = $cast(boat, v);
    $display(":assert: (%0d == 1)", implemented);
    $display(":assert: (%0d == 7)", fly.fly());
    $display(":assert: (%0d == 0)", missing);
  end
endmodule
