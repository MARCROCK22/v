module main

import shape

$if shape.on {
	const c0 = 1
} $else {
	const c0 = 0
}

$if !shape.on {
	const c1 = 1
} $else {
	const c1 = 0
}

$if shape.size != 6 {
	const c2 = 1
} $else {
	const c2 = 0
}

$if shape.size == 6 || shape.on {
	const c3 = 1
} $else {
	const c3 = 0
}

$if shape.size == 5 && shape.off {
	const c4 = 1
} $else {
	const c4 = 0
}

$if shape.name == 'x' {
	const c5 = 1
} $else {
	const c5 = 0
}

$if 5 >= shape.size {
	const c6 = 1
} $else {
	const c6 = 0
}

$if !(shape.size == 6) {
	const c7 = 1
} $else {
	const c7 = 0
}

$if linux && shape.on {
	const c8 = 1
} $else {
	const c8 = 0
}

$if shape.size == 5 && linux {
	const c9 = 1
} $else {
	const c9 = 0
}

$if windows && shape.on {
	const c10 = 1
} $else {
	const c10 = 0
}

$if shape.name.len == 1 {
	const c11 = 1
} $else {
	const c11 = 0
}


fn main() {
	println(c0)
	println(c1)
	println(c2)
	println(c3)
	println(c4)
	println(c5)
	println(c6)
	println(c7)
	println(c8)
	println(c9)
	println(c10)
	println(c11)
}
