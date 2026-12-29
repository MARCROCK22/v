module gm

import value { Value, Real }

pub const c = Value{}
pub const cr = Real{}

pub fn both[T](t T) (Value, Real) {
	return Value{}, Real{}
}
