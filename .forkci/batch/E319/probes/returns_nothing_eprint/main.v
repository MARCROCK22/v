fn note(n int) {
	println(n + 1)
}

fn call(eprint fn (int)) {
	eprint(4)
}

fn main() {
	call(note)
}
