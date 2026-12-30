module main

import shape

$if shape.ratio == 1.5 {
	const c0 = 1
} $else {
	const c0 = 0
}

$if shape.ratio != 1.5 {
	const c1 = 1
} $else {
	const c1 = 0
}

$if shape.letter == `a` {
	const c2 = 1
} $else {
	const c2 = 0
}

$if shape.letter == `b` {
	const c3 = 1
} $else {
	const c3 = 0
}

$if shape.ratio > 1.0 {
	const c4 = 1
} $else {
	const c4 = 0
}


fn main() {
	println(c0)
	println(c1)
	println(c2)
	println(c3)
	println(c4)
}
