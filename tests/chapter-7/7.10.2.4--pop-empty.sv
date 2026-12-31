// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1663


/*
:name: queue_pop_empty
:description: popping an empty queue returns the default value of the element type
:tags: 7.10.2.4 7.10.2.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

int qi[$];
logic [7:0] ql[$];
string qs[$];
int i = 5;
logic [7:0] l = 8'h55;
string s = "abc";

initial begin
	i = qi.pop_front();
	l = ql.pop_back();
	s = qs.pop_front();
	$display(":assert: ((%0d == 0) and (%0d == 0))", i, qi.size());
	$display(":assert: (('%b' == 'xxxxxxxx') and (%0d == 0))", l, ql.size());
	$display(":assert: ((%0d == 0) and (%0d == 0))", s.len(), qs.size());
end

endmodule
