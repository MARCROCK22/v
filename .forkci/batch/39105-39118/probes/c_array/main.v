const a = u8(200)
const b = [int(a + a), int(~a)]
const c = [u64(a + a), u64(~a)]!

fn main() {
	println(b)
	println(c)
}
