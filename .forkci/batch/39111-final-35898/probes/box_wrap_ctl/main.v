import mid

struct Crate[T] {
	q T
}

fn main() {
	b := Crate[int]{ q: 3 }
	println(mid.wrap(b).v.q)
}
