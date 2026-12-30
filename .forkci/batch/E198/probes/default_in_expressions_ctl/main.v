struct Row {
	same  [3]int = [3]int{init: 7}
	count [3]int = [3]int{init: index + 1}
	name  string
}

fn find(ok bool) ?Row {
	if ok {
		return Row{}
	}
	return none
}

fn first(r Row) int {
	return r.same[0]
}

fn total[T](n T) int {
	mut sum := 0
	for _ in 0 .. int(n) {
		r := Row{}
		sum += r.same[1]
	}
	return sum
}

fn main() {
	rows := {
		'a': Row{}
	}
	println(rows['a'].same[1])
	r := find(false) or { Row{ name: 'x' } }
	println(r.count[2])
	println(first(Row{}))
	s := Row{
		...r
		name: 'y'
	}
	println(s.same[0])
	println(total[int](3))
}
