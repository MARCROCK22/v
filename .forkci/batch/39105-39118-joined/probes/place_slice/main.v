const n = u8(200)
const sum = n + n

fn main() {
	mut a := [sum]u8{}
	a[143] = 9
	b := a[..]
	println(b.len)
	println(b[143])
}
