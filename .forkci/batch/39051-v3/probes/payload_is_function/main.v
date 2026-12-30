fn double(n int) int {
	return n * 2
}

fn pick() fn (int) int {
	return double
}

fn lists() fn (int) []int {
	return fn (n int) []int {
		return [n]
	}
}

fn start_pick() thread fn (int) int {
	return spawn pick()
}

fn start_lists() thread fn (int) []int {
	return spawn lists()
}

fn main() {
	a := start_pick()
	f := a.wait()
	println(f(4))
	b := start_lists()
	g := b.wait()
	println(g(5))
}
