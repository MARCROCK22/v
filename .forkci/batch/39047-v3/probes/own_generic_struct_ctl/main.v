struct Box[T] {
	x T
	n int = 8
}

fn main() {
	a := $zero(Box[int])
	println(a.n)
	b := $new(Box[string])
	println(b.n)
	println(b.x.len)
}
