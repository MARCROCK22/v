import m

enum Level as u64 {
	e_half = m.half
}

fn main() {
	println("${u64(Level.e_half)} ${u64(Level.e_half) == u64(m.half)}")
}
