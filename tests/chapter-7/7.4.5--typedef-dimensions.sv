// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1140
// Based on https://github.com/aionhw/xezim-core/issues/216
// Based on https://github.com/aionhw/xezim-core/issues/92


/*
:name: typedef_array_dimensions
:description: declarator dimensions are combined with the dimensions of the array type
:tags: 7.4.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

typedef bit [1:5] five_t;
typedef five_t [1:10] ten_t;
typedef five_t mem_t [0:3];
typedef int q_t[$];

ten_t v;
mem_t ba [0:7];
q_t l[$];

initial begin
	$display(":assert: ((%0d == 10) and (%0d == 5))", $size(v, 1), $size(v, 2));
	$display(":assert: ((%0d == 8) and (%0d == 4) and (%0d == 5))",
		$size(ba, 1), $size(ba, 2), $size(ba, 3));
	$display(":assert: ((%0d == 3) and (%0d == 160))", $dimensions(ba), $bits(ba));
	v = '0;
	v[2] = 5'h1f;
	$display(":assert: ('%h' == '01f0000000000')", {2'b00, v});

	l.push_back('{1, 2});
	l.push_back('{3, 4, 5});
	$display(":assert: ((%0d == 2) and (%0d == 2) and (%0d == 3))",
		l.size(), l[0].size(), l[1].size());
	$display(":assert: ((%0d == 2) and (%0d == 5))", l[0][1], l[1][2]);
end

endmodule
