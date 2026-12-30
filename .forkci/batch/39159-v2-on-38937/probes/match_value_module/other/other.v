module other

import os

pub struct Box[T] {
pub:
	v T
	t string
}

pub fn f() string {
	b := match os.args.len {
		0 { Box[int]{ v: 5, t: 'b' } }
		else { Box[int]{ v: 4, t: 'a' } }
	}
	return '${b.v} ${b.t}'
}
