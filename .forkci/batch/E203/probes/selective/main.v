import other
import some

struct Box[T] {
	v T
}

fn (b Box[T]) str() string {
	return 'main ${b.v}'
}

fn show_box() {
	println(some.show_box())
}

fn show_twin_box() {
	println(some.show_twin_box())
}

fn main() {
	show_box()
	println('---')
	show_twin_box()
	println('---')
	println(other.box().v)
	println(Box[int]{4})
	println(Box[string]{'x'}.str())
}
