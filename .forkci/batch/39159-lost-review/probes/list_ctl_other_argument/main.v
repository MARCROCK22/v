import other

struct Box[T] {
	q T
}

fn take(b Box[string]) string {
	return b.q
}

fn main() {
	println(other.list())
	println(take(Box[string]{ q: 'x' }))
}
