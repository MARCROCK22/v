const m64 = u64(0xffffffffffffffff)
const top = int(m64 >> 60)
const half = i64(m64 >> 1)
const part = u32(m64 >> 40)


enum Level as i64 {
	e_top = top
	e_half = half
	e_part = part
}

fn main() {
	println("${i64(Level.e_top)} ${i64(Level.e_top) == i64(top)}")
	println("${i64(Level.e_half)} ${i64(Level.e_half) == i64(half)}")
	println("${i64(Level.e_part)} ${i64(Level.e_part) == i64(part)}")
}
