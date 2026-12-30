@[translated]
module main

const n = u8(200)
const sum = n + n
const size = int(sum)

fn main() {
	println([size]u8{}.len == size)
	println([sum]u8{}.len == int(sum))
}
