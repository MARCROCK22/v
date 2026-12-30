struct Box[T] {
	v T
}

fn new[T](v T) Box[T] {
	return Box[T]{v}
}

fn Box.of[T](v T) Box[T] {
	return Box[T]{v}
}

fn main() {
	a := Box[[]int]{
		v: [1]
	}
	b := Box[map[string][]int]{}
	c := Box[Box[[]int]]{
		v: a
	}
	d := [Box[[]int]{}, Box[[]int]{[2]}]
	e := new[[]int]([3])
	f := &Box[[2]int]{}
	println('${a.v} ${b.v} ${c.v.v} ${d.len} ${e.v} ${f.v}')
}
