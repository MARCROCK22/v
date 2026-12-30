fn show[T](a ?T, b ?T) {
	println(a == none && b == none)
}

fn main() {
	show(none, none)
}
