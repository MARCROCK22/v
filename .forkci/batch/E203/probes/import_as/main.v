import other as o

struct Box[T] {
	v T
}

fn (b Box[T]) str() string {
	return 'main ${b.v}'
}

fn show_box() {
	println(o.box())
	println('${o.box()}')
	x := o.Box[int]{3}
	println(x.str())
}

fn show_twin_box() {
	println(o.twin_box())
	println('${o.twin_box()}')
	x := o.TwinBox[int]{3}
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
