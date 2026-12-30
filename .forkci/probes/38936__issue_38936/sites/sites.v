module sites

import shape

pub fn run() {
	$if shape.Num is int {
		println(1)
	} $else {
		println(2)
	}
}
