fn note(n int) {
	println(n + 1)
}

fn call(print fn (int)) {
	print(4)
}

fn main() {
	call(note)
}
