type Items = []u8

fn main() {
	mut a := Items([u8(200), 100])
	println(a.first() + a.last())
	println(a.hex())
}
