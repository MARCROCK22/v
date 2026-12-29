import other

struct Value {
	n int = 5
}

fn main() {
	_ = other.touch()
	v := Value{}
	println(v.n)
}
