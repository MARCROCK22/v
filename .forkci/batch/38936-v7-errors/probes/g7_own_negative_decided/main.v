module main

const low = -5
const ratio = -1.5
const size = 5
const on = true

$if low ** 2 == 25 {
	const a_0 = 'then'
} $else {
	const a_0 = 'else'
}

$if low << 1 == -10 {
	const a_1 = 'then'
} $else {
	const a_1 = 'else'
}

$if low == 5 {
	const a_2 = 'then'
} $else {
	const a_2 = 'else'
}

$if low in [-5] {
	const a_3 = 'then'
} $else {
	const a_3 = 'else'
}

$if low ? {
	const a_4 = 'then'
} $else {
	const a_4 = 'else'
}

$if low == -5 || low % 0 == 1 {
	const a_5 = 'then'
} $else {
	const a_5 = 'else'
}

$if low == 5 && low % 0 == 1 {
	const a_6 = 'then'
} $else {
	const a_6 = 'else'
}

fn main() {
	println(a_0)
	println(a_1)
	println(a_2)
	println(a_3)
	println(a_4)
	println(a_5)
	println(a_6)
}
