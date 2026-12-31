// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/571


/*
:name: compilation_unit_timeunit
:description: a timeunit declaration in the compilation unit applies to its tasks and classes and to modules without a time unit
:tags: 3.14.2.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
timeunit 10ns;
timeprecision 1ns;

task automatic unit_pause();
  #5;
endtask

class unit_timer;
  task run();
    #5;
  endtask
endclass

module no_unit (output bit done);
  initial #5 done = 1;
endmodule

module top;
  timeunit 1ns;
  timeprecision 1ns;

  bit done;
  realtime t_module, t_task, t_class;
  unit_timer timer;
  no_unit u (.done(done));

  initial begin
    wait (done);
    t_module = $realtime;
  end

  initial begin
    timer = new;
    unit_pause();
    t_task = $realtime;
    timer.run();
    t_class = $realtime;
    #10;
    $display(":assert: (%0.0f == 50)", t_module);
    $display(":assert: (%0.0f == 50)", t_task);
    $display(":assert: (%0.0f == 100)", t_class);
  end
endmodule
