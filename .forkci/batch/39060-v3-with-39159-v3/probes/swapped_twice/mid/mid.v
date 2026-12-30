module mid

import lib

pub type Pair[A, B] = lib.Pair[B, A]

pub fn make() Pair[int, string] {
	return Pair[int, string]{
		a: 'x'
		b: 1
	}
}

pub fn inside() string {
	p := make()
	return p.names[bool]() + ' ' + make().names[u8]()
}
