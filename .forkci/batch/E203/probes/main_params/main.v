import other

struct Box[U] {
	v U
}

fn (b Box[U]) str() string {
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
	println(Box[int]{4})
	println(Box[string]{'x'}.str())
}
