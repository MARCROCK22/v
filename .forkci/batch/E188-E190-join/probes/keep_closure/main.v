import other

struct Box[T] {
	q T
}

fn main() {
	println(Box[string]{ q: 'x' }.q)
	b := other.make(3)
	f := fn [b] () int {
		return b.a
	}
	println(f())
}
