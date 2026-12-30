import other

struct Box[T] {
	v T
}

fn (b Box[T]) str() string {
	return 'main ${b.v}'
}

fn show_box() {
	x := other.Box[int, string]{3, 'y'}
	println(x)
	println('${x}')
	println(x.str())
}

fn show_twin_box() {
	x := other.TwinBox[int, string]{3, 'y'}
	println(x)
	println('${x}')
	println(x.str())
}

fn main() {
	show_box()
	println('---')
	show_twin_box()
	println('---')
	println(Box[int]{4})
	println(Box[string]{'x'}.str())
}
