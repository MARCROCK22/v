fn id[U](x U) U {
	return x
}

struct Box[T] {
	val   T
	texts []string = [['z']].map(fn (v []string) string {
	n, w := v, 1
	p := id(n)
	q := id(w)
	return '${p.len} ${q}'
})
}

fn main() {
	mut n := 2
	boxes := []Box[int]{len: n}
	n++
	println(boxes[1].texts)
	r1 := id(n)
	println(r1)
}
