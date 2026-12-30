import m

enum Level as u64 {
	e_third = m.third
}

fn main() {
	println("${u64(Level.e_third)} ${u64(Level.e_third) == u64(m.third)}")
}
