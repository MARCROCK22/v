struct Receiver {
	n int = 7
}

struct Box[T] {
	name string
	item T
}

fn (r Receiver) many[T](list ...Box[T]) int {
	return list.len
}

fn main() {
	r := Receiver{}
	println(r.many([1, 2]))
}
