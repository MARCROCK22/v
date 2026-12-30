import other

type Box[T] = other.Box[T]

fn (b Box[T]) str() string {
	return 'main ${b.v}'
}

fn show_box() {
	println(other.box())
	println('${other.box()}')
	println(other.box().str())
}

fn show_twin_box() {
	println(other.twin_box())
	println('${other.twin_box()}')
	println(other.twin_box().str())
}

fn main() {
	show_box()
	println('---')
	show_twin_box()
	println('---')
	x := Box[int](other.box())
	println(x)
	println(x.str())
}
