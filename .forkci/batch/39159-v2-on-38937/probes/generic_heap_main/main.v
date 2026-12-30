import other

struct Box[T] {
	q T
	n string
}

fn take(b Box[int]) string {
	return '${b.q} ${b.n}'
}

fn gen[T](v T) string {
	b := &Box[T]{ q: v, n: 'a' }
	return '${b.q} ${b.n}'
}

fn f() string {
	return gen(4)
}

fn main() {
	println(f())
	println(other.g())
	println(take(Box[int]{ q: 1, n: 'm' }))
}
