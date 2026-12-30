struct Receiver {
	n int = 7
}

struct Box[T] {
	name string
	item T
}

fn (r Receiver) many[T](list ...Box[T]) string {
	return '${T.name} ${list.len}'
}

fn main() {
	r := Receiver{}
	boxes := [Box[int]{'a', 1}, Box[int]{'b', 2}]
	println(r.many(boxes))
}
