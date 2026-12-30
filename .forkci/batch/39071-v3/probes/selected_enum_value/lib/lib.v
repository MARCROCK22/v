module lib

import value { Level }

pub enum A {
	x = int(Level.high)
	z
}

pub fn f() string {
	return '${int(A.x)} ${int(A.z)}'
}
