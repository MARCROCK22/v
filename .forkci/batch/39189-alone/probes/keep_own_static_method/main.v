import calc

struct Own {}

fn Own.inc(n int) int {
	return n + 2
}

fn main() {
	t := spawn Own.inc(1)
	println(t.wait())
}
