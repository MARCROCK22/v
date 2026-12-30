import mid

struct Crate[T] {
	q T
}

fn main() {
	b := Crate[int]{ q: 3 }
	println(mid.list(b)[0].q)
}
