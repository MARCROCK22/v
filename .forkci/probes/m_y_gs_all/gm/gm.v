module gm

import value { Value, Real }

pub struct Bx[T] {
pub:
	t T
	k int = 4
}

pub struct Ga[T] {
pub:
	t T
	v Value = Value{ n: 3 }
}

pub struct Gb[T] {
pub:
	t T
	v Value = Value{}
	r Real  = Real{}
}

pub struct Gc[T] {
pub:
	b Bx[T] = Bx[T]{}
	l []T   = []T{}
}

pub fn use(v Value, r Real) bool {
	return v.n == 7 && r is int
}
