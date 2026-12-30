import other

struct Box[K] {
	k int = 9
	a K
}

fn (x Box[K]) + (y Box[K]) Box[K] {
	return Box[K]{
		a: x.a - y.a
	}
}

fn (x Box[K]) == (y Box[K]) bool {
	return x.a != y.a
}

fn (x Box[K]) < (y Box[K]) bool {
	return x.a > y.a
}

fn main() {
	println(other.f())
	println((Box[int]{ a: 1 } + Box[int]{ a: 2 }).a)
}
