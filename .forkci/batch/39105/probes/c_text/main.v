const a = u8(200)
const b = '${a + a} ${u64(a + a)}'

fn main() {
	println(b)
}
