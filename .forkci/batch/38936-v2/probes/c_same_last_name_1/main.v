module main

import shape
import a.shape as inner

$if shape.size == 7 {
	const x = 1
} $else {
	const x = 0
}

$if inner.size == 5 {
	const y = 1
} $else {
	const y = 0
}

fn main() {
	println(x)
	println(y)
}
