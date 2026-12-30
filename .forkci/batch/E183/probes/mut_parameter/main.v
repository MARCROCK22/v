fn next(mut q chan [3]int) int {
	x := <-q
	return x[2]
}

fn main() {
	mut q := chan [3]int{cap: 1}
	q <- [1, 2, 3]!
	println(next(mut q))
}
