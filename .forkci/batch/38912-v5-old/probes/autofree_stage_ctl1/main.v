fn run(n int) {
	mut s := 'a'.repeat(3)

	for i in 0 .. n {
		s += 'b'.repeat(i + 1)
	}
	println(s)

}

fn main() {
	run(3)
}
