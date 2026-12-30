const n = 70000
const small = i32(70000)
const wide = i64(70000)

fn main() {
	mut x := n
	x += 0
	println(x * n)
	println(small * small)
	println(wide * n)
	println(70000 * 70000)
	println(n + n)
}
