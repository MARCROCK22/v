import other

fn main() {
	_ = other.touch()
	e := Error{}
	println(e.msg().len)
}
