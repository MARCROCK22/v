const n = u8(200)
const sum = n + n

type Block = [sum]u8

fn main() {
	b := Block{}
	println(b.len)
	println(sizeof(Block))
}
