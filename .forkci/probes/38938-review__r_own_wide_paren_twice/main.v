const max = u64(0xffffffffffffffff)
const half = max >> 1
const quarter = (half + 1) / 2

enum Level as u64 {
	e_quarter = quarter
}

fn main() {
	println("${u64(Level.e_quarter)} ${u64(Level.e_quarter) == u64(quarter)}")
}
