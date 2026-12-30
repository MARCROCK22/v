module maker

import other as zz

pub fn make[T]() T {
	_ := zz.size
	return T{}
}
