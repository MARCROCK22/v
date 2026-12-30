// `int` has 64 bits: is the product of two constants computed with 64 bits too?
const n = 100000
const product = n * n
const large = u16(65200) * 70000
const mask = 0xFFFF_FFFF
const above = mask + 1

fn function_product() int {
	return n * n
}

fn small_product(x u16) int {
	return x * 70000
}

fn main() {
	mut x := 100000
	println('${x * x} ${product} ${function_product()}')
	mut y := 65200
	println('${y * 70000} ${large} ${small_product(65200)}')
	mut z := 0xFFFF_FFFF
	println('${z + 1} ${above} ${mask + 1}')
	println('${[n * n / 1000000000]u8{}.len} ${n * n / 1000000000}')
}
