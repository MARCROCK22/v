const a = i32(100)
const b = u32(4294967000)
const k = int(int(a + b) - 4294966000)

fn f() int {
	return int(int(a + b) - 4294966000)
}

fn main() {
	println([k]u8{}.len)
	println([int(int(a + b) - 4294966000)]u8{}.len)
	println(k)
	println(f())
}
