@[generated]
module main

const size = 2

struct thing {
	n int
}

struct Box[T] {
	v T
}

struct Row {
	boxes [size]Box[thing]
}

fn total(b [size]Box[thing]) int {
	return b[0].v.n + b[1].v.n
}

fn main() {
	r := Row{}
	println('${r.boxes.len} ${r.boxes[1].v.n}')
	c := [size]Box[thing]{init: Box[thing]{thing{index}}}
	println(c[1].v.n)
	println(total([Box[thing]{thing{2}}, Box[thing]{thing{3}}]!))
}
