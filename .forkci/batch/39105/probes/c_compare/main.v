const a = u8(200)
const same = a + a == u8(144)
const less = a + a < a
const both = a + a < a && ~a == u8(55)

fn main() {
	println(same)
	println(less)
	println(both)
}
