import m

enum Level as u64 {
	e_rest = m.rest
}

fn main() {
	println("${u64(Level.e_rest)} ${u64(Level.e_rest) == u64(m.rest)}")
}
