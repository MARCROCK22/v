import m

enum Level as u64 {
	e_quarter = m.quarter
}

fn main() {
	println("${u64(Level.e_quarter)} ${u64(Level.e_quarter) == u64(m.quarter)}")
}
