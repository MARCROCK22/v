module maker

import other as sizes

pub fn make[T]() T {
	_ := sizes.size
	return T{}
}
