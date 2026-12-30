fn run(n int) {
	mut s := ?string('a'.repeat(3))
	if s != none {
		for i in 0 .. n {
			s = s + 'b'.repeat(i + 1)
		}
		println(s)
	}
}

fn main() {
	run(3)
}
