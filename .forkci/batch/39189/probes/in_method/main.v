import calc

struct Box {
	n int
}

fn (b Box) run() int {
	t := spawn calc.inc(b.n)
	return t.wait()
}

fn main() {
	println(Box{ n: 5 }.run())
}
