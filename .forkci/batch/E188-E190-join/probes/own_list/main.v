import other

struct Box[T] {
	q T
}

fn wrap[T](v T) []Box[T] {
	return [Box[T]{ q: v }]
}

fn main() {
	println(other.f())
	println(wrap(3)[0].q)
}
