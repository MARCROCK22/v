module sites

import shape

pub fn imported_module() []string {
	mut seen := []string{}
	$if shape.Num is int {
		seen << 'is'
	} $else {
		seen << 'wrong is'
	}
	$if shape.Num !is int {
		seen << 'wrong !is'
	}
	$if shape.size == 5 {
		seen << '=='
	}
	$if shape.name.len == 1 {
		seen << 'len'
	}
	return seen
}
