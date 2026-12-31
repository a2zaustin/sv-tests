// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/427
// Based on https://github.com/aionhw/xezim/issues/2752
// Based on https://github.com/aionhw/xezim/issues/3224


/*
:name: c_virtual_interface_in_aggregates
:description: virtual interfaces in structures, arrays and associative arrays
:tags: 25.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
interface ifc;
	logic [3:0] a = 5;
endinterface

module top;

typedef struct {
	virtual ifc x[2];
	int n;
} s_t;

class cfg;
	virtual ifc arr[2];
	virtual ifc aa[string];
endclass

ifc u();
s_t s;
s_t q[$];
cfg c = new;

initial begin
	s.x[1] = u;
	q.push_back(s);
	c.arr[1] = u;
	c.aa["k"] = u;
	#1;
	$display(":assert: ((%0d == 5) and (%0d == 5))", s.x[1].a, q[0].x[1].a);
	$display(":assert: ((%0d == 1) and (%0d == 0))", s.x[0] == null, c.arr[1] == null);
	q[0].x[1].a = 9;
	#1;
	$display(":assert: ((%0d == 9) and (%0d == 9) and (%0d == 9))", u.a, c.arr[1].a, c.aa["k"].a);
end

endmodule
