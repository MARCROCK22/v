import other

struct Box[T] {
	v T
}

fn (b Box[T]) str() string {
	return 'main ${b.v}'
}

fn show_box() {
	xs := [other.box(), other.box()]!
	println(xs)
	println(xs[1])
	println(xs[1].str())
}

fn show_twin_box() {
	xs := [other.twin_box(), other.twin_box()]!
	println(xs)
	println(xs[1])
	println(xs[1].str())
}

fn main() {
	show_box()
	println('---')
	show_twin_box()
	println('---')
	println(Box[int]{4})
	println(Box[string]{'x'}.str())
}
