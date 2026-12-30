import geo

type Small = u16

const n = u8(100)
const sum = n + n + n
const here = Small(200) + Small(200)
const both = geo.sum + geo.sum

fn main() {
	println(geo.Box{}.data.len)
	println(geo.Box{}.more.len)
	println(geo.block().len)
	println(geo.aliased_len())
	println([geo.sum]u8{}.len)
	println([geo.aliased]u8{}.len)
	println([geo.size]u8{}.len)
	println(geo.size)
	println([sum]u8{}.len)
	println([here]u8{}.len)
	println([both]u8{}.len)
	println(int(both))
}
