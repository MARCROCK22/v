module main

import a.shape as inner
import shape

$if shape.size == 5 {
	const a = 1
} $else {
	const a = 0
}

$if inner.size == 7 {
	const b = 1
} $else {
	const b = 0
}

fn main() {
	println(a)
	println(b)
}
