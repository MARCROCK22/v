import geo as g

type Small = u16

const n = u8(100)
const sum = n + n + n
const here = Small(200) + Small(200)
const both = g.sum + g.sum

fn main() {
	println(g.Box{}.data.len)
	println(g.Box{}.more.len)
	println(g.block().len)
	println(g.aliased_len())
	println([g.sum]u8{}.len)
	println([g.aliased]u8{}.len)
	println([g.size]u8{}.len)
	println(g.size)
	println([sum]u8{}.len)
	println([here]u8{}.len)
	println([both]u8{}.len)
	println(int(both))
}
