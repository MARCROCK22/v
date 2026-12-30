const n = u8(200)
const sum = n + n

fn main() {
	a := [sum][n + 60]u8{}
	println(a.len)
	println(a[0].len)
	println(sizeof(a))
}
