import shapes

fn find(ok bool) ?shapes.Row {
	if ok {
		return shapes.Row{}
	}
	return none
}

fn first(r shapes.Row) int {
	return r.same[0]
}

fn total[T](n T) int {
	mut sum := 0
	for _ in 0 .. int(n) {
		r := shapes.Row{}
		sum += r.same[1]
	}
	return sum
}

fn main() {
	rows := {
		'a': shapes.Row{}
	}
	println(rows['a'].same[1])
	r := find(false) or { shapes.Row{ name: 'x' } }
	println(r.count[2])
	println(first(shapes.Row{}))
	s := shapes.Row{
		...r
		name: 'y'
	}
	println(s.same[0])
	println(total[int](3))
}
