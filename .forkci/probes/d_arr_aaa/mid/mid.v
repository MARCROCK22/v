module mid

import aaa { Real }

pub struct H {
pub mut:
	a int
	r Real = Real{}
	l []Real = []Real{len: 2, init: Real{}}
	k []Real = [Real{}]
}

pub struct G[T] {
pub mut:
	t T
	r Real = Real{}
	l []Real = []Real{len: 2, init: Real{}}
}

pub fn zero[T]() T { return T{} }

pub fn show[T](t T) string {
	r := Real{}
	return aaa.name(r)
}
