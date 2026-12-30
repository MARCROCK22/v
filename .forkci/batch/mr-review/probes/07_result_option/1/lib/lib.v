module lib

pub fn used() int {
	return 1
}

pub struct A {
pub:
	a int
}

pub struct B {
pub:
	b string
}

pub fn res(n int) !(A, B) {
	if n > 9 {
		return error('big')
	}
	return A{n}, B{'x'}
}

pub fn opt(n int) ?(B, A) {
	if n > 9 {
		return none
	}
	return B{'x'}, A{n}
}
