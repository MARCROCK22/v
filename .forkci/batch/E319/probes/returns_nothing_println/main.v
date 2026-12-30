fn note(n int) {
	println(n + 1)
}

fn call(println fn (int)) {
	println(4)
}

fn main() {
	call(note)
}
