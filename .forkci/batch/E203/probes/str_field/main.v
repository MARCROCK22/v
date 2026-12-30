import other

struct Box[T] {
	v T
}

fn (b Box[T]) str() string {
	return 'main ${b.v}'
}

struct Holder {
	b other.Box[int]
}

fn show_box() {
	x := Holder{other.box()}
	println(x)
	println(x.b)
	println('${x.b}')
	println(x.b.str())
}

struct TwinHolder {
	b other.TwinBox[int]
}

fn show_twin_box() {
	x := TwinHolder{other.twin_box()}
	println(x)
	println(x.b)
	println('${x.b}')
	println(x.b.str())
}

fn main() {
	show_box()
	println('---')
	show_twin_box()
	println('---')
	println(Box[int]{4})
	println(Box[string]{'x'}.str())
}
