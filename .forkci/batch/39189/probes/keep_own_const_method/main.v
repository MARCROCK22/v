import calc

const own = Own{}

struct Own {}

fn (o Own) inc(n int) int {
	return n + 2
}

fn main() {
	t := spawn own.inc(1)
	println(t.wait())
}
