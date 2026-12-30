import value

struct Box[T] {
	k int = 9
	a T
}

fn f() string {
	l := [Box[int]{ a: 1 }, Box[int]{ a: 4 }]
	return (l[1].k + l[1].a).str()
}

fn main() {
	println(f())
	other := value.Box[int]{
		v: 5
	}
	println(other.v)
}
