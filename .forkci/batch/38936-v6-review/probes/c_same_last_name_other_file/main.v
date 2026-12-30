module main

import shape
import user

$if shape.size == 7 {
	const a = 1
} $else {
	const a = 0
}

fn main() {
	println(a)
	println(user.get())
}
