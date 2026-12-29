module use

import shape { Value }

pub fn make(x Value) fn () string {
	return fn [x] () string {
		return x.type_name()
	}
}
