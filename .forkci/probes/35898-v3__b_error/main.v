import other

fn main() {
	other.touch()
	e := Error{}
	println(e.msg().len)
}
