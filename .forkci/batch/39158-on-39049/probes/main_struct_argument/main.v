import value

struct Box[T] {
	k int = 9
	a T
}

fn take(b Box[int]) int {
	return b.a + b.k
}

fn f() string {
	return take(Box[int]{ a: 1 }).str()
}

fn main() {
	println(f())
	other := value.Box[int]{
		v: 5
	}
	println(other.v)
}
