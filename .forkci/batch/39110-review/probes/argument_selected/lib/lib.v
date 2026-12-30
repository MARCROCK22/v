module lib

import value { Own }

pub fn g() string {
	return Own{}.name + 'x'
}

pub fn f[T]() int {
	return T{}.name + 1
}
