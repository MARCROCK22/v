import other

struct Box[T] {
	v T
}

fn (b Box[T]) str() string {
	return 'main ${b.v}'
}

fn text[T](v T) string {
	return '${v}' + v.str()
}

fn show_box() {
	println(text(other.box()))
	println(other.text(other.box()))
}

fn show_twin_box() {
	println(text(other.twin_box()))
	println(other.text(other.twin_box()))
}

fn main() {
	show_box()
	println('---')
	show_twin_box()
	println('---')
	println(text(Box[int]{4}))
	println(other.text(Box[int]{4}))
}
