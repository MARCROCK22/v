import other

struct Box[T] {
	v T
}

fn (b Box[T]) str() string {
	return 'main ${b.v}'
}

fn show_box() {
	println(other.show_box())
	println(other.box().show())
}

fn show_twin_box() {
	println(other.show_twin_box())
	println(other.twin_box().show())
}

fn main() {
	show_box()
	println('---')
	show_twin_box()
	println('---')
	println(Box[int]{4})
	println(Box[string]{'x'}.str())
}
