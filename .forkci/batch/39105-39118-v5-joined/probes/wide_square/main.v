const n = 70000
const square = n * n
const remainder = n * n % 999
const plus_one = 1 + n * n
const half = (n * n) / 2
const negative = -n * n
const lowest = -2147483647 - 1
const opposite = -lowest

fn main() {
	println(square)
	println(remainder)
	println(plus_one)
	println(half)
	println(negative)
	println(opposite)
	println([square, remainder])
}
