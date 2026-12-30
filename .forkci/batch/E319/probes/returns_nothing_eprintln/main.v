fn note(n int) {
	println(n + 1)
}

fn call(eprintln fn (int)) {
	eprintln(4)
}

fn main() {
	call(note)
}
