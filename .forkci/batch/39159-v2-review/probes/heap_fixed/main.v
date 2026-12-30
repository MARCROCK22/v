import other

struct Box[T] {
	q T
	n string
	p0 int
	p1 int
	p2 int
	p3 int
	p4 int
	p5 int
	p6 int
	p7 int
}

fn take(b Box[int]) string {
	return '${b.q} ${b.n}'
}

fn main() {
	println(other.f())
	println(take(Box[int]{ q: 1, n: 'm' }))
}
