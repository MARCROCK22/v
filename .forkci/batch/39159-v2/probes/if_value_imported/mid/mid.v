module mid

import os
import value { Box }

pub fn f() string {
	b := if os.args.len > 0 { Box[int]{ v: 4, t: 'a' } } else { Box[int]{ v: 5, t: 'b' } }
	return '${b.v} ${b.t}'
}
