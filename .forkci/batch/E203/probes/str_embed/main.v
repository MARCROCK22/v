import other

struct Box[T] {
	v T
}

fn (b Box[T]) str() string {
	return 'main ${b.v}'
}

struct Wrap {
	other.Box[int]
}

fn show_box() {
	x := Wrap{
		Box: other.box()
	}
	println(x)
	println(x.str())
}

struct TwinWrap {
	other.TwinBox[int]
}

fn show_twin_box() {
	x := TwinWrap{
		TwinBox: other.twin_box()
	}
	println(x)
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
