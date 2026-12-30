const all = u32(0xffffffff)
const next = u64(all + 1)

enum Level as u64 {
	e_next = next
}

fn main() {
	println("${u64(Level.e_next)} ${u64(Level.e_next) == u64(next)}")
}
