const size = 2

struct Box[T] {
	value T
}

struct Thing {
	n int
}

fn main() {
	a := [2]Box[Thing]{init: Box[Thing]{Thing{index}}}
	println(a[1].value.n)
}
