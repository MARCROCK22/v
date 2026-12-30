import value

struct Box[T] {
	k int = 9
	a T
}

fn f() string {
	return Box[int]{ a: 2 }.a.str()
}

fn main() {
	println(f())
	other := value.Box[int]{
		v: 5
	}
	println(other.v)
}
