fn note(n int) {
	println(n + 1)
}

fn call(act fn (int)) {
	act(4)
}

fn main() {
	call(note)
}
