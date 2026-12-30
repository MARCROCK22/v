module main

import shape

$if shape.Num is int && shape.five == 6 {
	const a = 1
} $else {
	const a = 0
}

fn main() {
	println(a)
}
