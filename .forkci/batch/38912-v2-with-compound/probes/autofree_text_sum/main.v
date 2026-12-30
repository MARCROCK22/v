type Val = int | string

fn run(n int) {
	mut s := Val('a'.repeat(3))
	if mut s is string {
	for i in 0 .. n {
		s += 'b'.repeat(i + 1)
	}
	println(s)
	}
}

fn main() {
	run(3)
}
