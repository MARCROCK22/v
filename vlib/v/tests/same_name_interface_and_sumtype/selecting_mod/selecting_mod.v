module selecting_mod

import struct_mod { Any, Mixed }

// Holder has a default that names a selectively imported struct.
pub struct Holder {
pub:
	value Any = Any{}
}

// GenericHolder is Holder with a type parameter.
pub struct GenericHolder[T] {
pub:
	item  T
	value Any = Any{}
}

// new_mixed returns the empty value of a selectively imported sum type.
pub fn new_mixed() Mixed {
	return Mixed{}
}

// zero returns the zero value of T, which can be a type of the caller named like
// one that this file selects.
pub fn zero[T]() T {
	return T{}
}
