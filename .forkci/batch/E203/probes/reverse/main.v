import other
import third

struct Box[T] {
	v T
}

struct TwinBox[T] {
	v T
}

fn show_box() {
	x := Box[int]{4}
	println(x)
	println('${x}')
	println(x.str())
	println(other.text(x))
	println(third.text(x))
}

fn show_twin_box() {
	x := TwinBox[int]{4}
	println(x)
	println('${x}')
	println(x.str())
	println(other.text(x))
	println(third.text(x))
}

fn main() {
	show_box()
	println('---')
	show_twin_box()
	println('---')
	println(other.Box[int]{3})
	println(third.text(other.Box[int]{3}))
}
