fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

struct Box[T] {
	value T
}

type IntBox = Box[int]

fn make(n int) IntBox {
	return IntBox{
		value: n
	}
}

fn (a V) == (b V) bool {
	return make(a.n).value == make(b.n).value
}

fn main() {
	versions := [V{3}, V{1}]
	println(V{1} in versions)
	println(V{2} in versions)
}
