const n = 70000
const large = 2147483647
const low = -2147483647

fn main() {
	println(large + large)
	println(low - large)
	println(n * n % 999)
	println(n * n / 1000)
	println((n * n) & 0xffff_ffff_ffff)
	println(1 + n * n)
	println(-n * n)
}
