const a = u32(4000000000)
const b = u64(a + a)
const c = u64(a) + u64(a)
const d = i64(int(1) << 20)
const e = u64(1) << 40
const f = -5
const g = i64(-5)

fn main() {
	println(b)
	println(c)
	println(d)
	println(e)
	println(f)
	println(g)
}
