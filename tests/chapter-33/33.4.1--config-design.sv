// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from slang (https://github.com/MikePopoloski/slang), tests/unittests/ast/ConfigTests.cpp
// Copyright (c) 2015-2026 Michael Popoloski, MIT license, see tests/LICENSE.slang


/*
:name: config_design
:description: configuration selecting the top module
:tags: 33.4.1
:top_module: cfg
*/
config cfg;
  design top;
endconfig

module top;
endmodule

// not part of the design selected by cfg
module unused;
  $error("module outside of the configured design was elaborated");
endmodule
