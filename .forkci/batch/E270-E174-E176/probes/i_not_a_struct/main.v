interface Any {}

const n = Any(5)
const s = Any('abc')

fn run() {
	if n is int {
		println(n + 1)
	}
	if s is string {
		println(s.len)
	}
}

fn main() {
	run()
}
