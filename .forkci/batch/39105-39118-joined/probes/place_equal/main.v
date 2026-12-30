const n = u8(200)
const sum = n + n

fn main() {
	a := [sum]u8{}
	b := [144]u8{}
	println(a == b)
	mut c := [144]u8{}
	c = a
	println(c.len)
}
