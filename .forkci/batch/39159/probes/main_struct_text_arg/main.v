import value

struct Box[T] {
	k int = 9
	a T
}

fn f() string {
	b := Box[string]{
		a: 'own'
	}
	return '${b.a} ${b.k}'
}

fn main() {
	println(f())
	other := value.Box[int]{
		v: 5
	}
	println(other.v)
}
