// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c30_spec.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: path_source_not_a_port
:description: a module path cannot start at an internal net
:tags: 30.4.1
:should_fail_because: a module path source shall be connected to an input or inout port
*/
module top(input a, output y);
  wire w;
  buf g1 (w, a);
  buf g2 (y, w);
  specify
    (w => y) = 3;
  endspecify
endmodule
