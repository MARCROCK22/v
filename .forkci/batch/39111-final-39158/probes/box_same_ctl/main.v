import mid

struct Crate[T] {
	q T
}

fn main() {
	b := Crate[int]{ q: 3 }
	println(mid.same(b).q)
}
