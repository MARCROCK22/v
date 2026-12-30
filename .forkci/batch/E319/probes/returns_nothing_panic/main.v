fn note(n int) {
	println(n + 1)
}

fn call(panic fn (int)) {
	panic(4)
}

fn main() {
	call(note)
}
