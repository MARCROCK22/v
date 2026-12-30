module mid

import os
import value { Box }

pub fn f() string {
	b := match os.args.len {
		0 { Box[int]{ v: 5, t: 'b' } }
		else { Box[int]{ v: 4, t: 'a' } }
	}
	return '${b.v} ${b.t}'
}
