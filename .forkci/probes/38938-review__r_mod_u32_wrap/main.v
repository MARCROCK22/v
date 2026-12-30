import m

enum Level as u64 {
	e_next = m.next
}

fn main() {
	println("${u64(Level.e_next)} ${u64(Level.e_next) == u64(m.next)}")
}
