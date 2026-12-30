import other

fn main() {
	println(other.touch())
	e := other.Error{}
	println(e is string)
	println(other.Error(3))
}
