// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from slang (https://github.com/MikePopoloski/slang), tests/unittests/ast/CoverTests.cpp
// Copyright (c) 2015-2026 Michael Popoloski, MIT license, see tests/LICENSE.slang


/*
:name: covergroup_methods
:description: predefined coverage methods
:tags: 19.8
:unsynthesizable: 1
*/
module top;
  covergroup cg (int xb, yb, ref int x, y);
    coverpoint x { bins xbins[] = { [0:xb] }; }
    coverpoint y { bins ybins[] = { [0:yb] }; }
  endgroup

  int a, b, c, d;
  cg cv1 = new(1, 2, a, b); // cv1.x has 2 bins, cv1.y has 3 bins
  cg cv2 = new(3, 6, c, d); // cv2.x has 4 bins, cv2.y has 7 bins

  int covered, total;
  real r;
  initial begin
    cv1.set_inst_name("cv1");
    cv1.start();
    cv1.sample();
    cv1.x.stop();
    r = cv1.x.get_inst_coverage(covered, total);
    r = cv1.get_inst_coverage();
    r = cg::x::get_coverage(covered, total);
    r = cg::get_coverage();
  end
endmodule
