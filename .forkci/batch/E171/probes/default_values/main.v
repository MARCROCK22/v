const size = 2

struct Box[T] {
	value T
}

struct Thing {
	n    int = 5
	name string
	list []int
}

struct Tag[T] {
	value T
	kind  int = 7
}

fn main() {
	a := [size]Box[Thing]{}
	println(a[1].value.n)
	println(a[1].value.name.len)
	println(a[1].value.list.len)
	b := [size]Tag[int]{}
	println(b[1].kind)
}
