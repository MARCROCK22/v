const low = i64(-9)
const half = low / 2
const rest = low % 5

enum Level as i64 {
	e_half = half
}

fn main() {
	println("${i64(Level.e_half)} ${i64(Level.e_half) == i64(half)}")
}
