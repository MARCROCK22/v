module mid

import value { Value, Real }

pub struct Holder {
pub:
	x Value = Value{}
	r Real = Real{}
}

pub fn make() Value {
	return Value{}
}

pub fn make_real() Real {
	return Real{}
}

pub fn zero[T]() T {
	return T{}
}
