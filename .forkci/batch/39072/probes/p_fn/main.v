type Op = fn (int) int

fn inc(n int) int {
	return n + 1
}

fn main() {
	mut a := [inc]
	println(a.last()(1) + 1)
}
