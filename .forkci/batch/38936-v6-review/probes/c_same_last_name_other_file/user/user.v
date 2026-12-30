module user

import a.shape

$if shape.size == 5 {
	const a = 1
} $else {
	const a = 0
}

pub fn get() int {
	return a
}
