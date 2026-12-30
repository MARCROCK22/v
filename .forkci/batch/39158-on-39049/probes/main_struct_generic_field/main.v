import value

struct Box[T] {
	k int = 9
	a T
}

struct G[T] {
	b Box[T]
}

fn f() string {
	return G[int]{}.b.k.str()
}

fn main() {
	println(f())
	other := value.Box[int]{
		v: 5
	}
	println(other.v)
}
