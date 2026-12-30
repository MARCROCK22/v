fn total(o ?[]int) int {
	l := o or { return -1 }
	mut s := 0
	for v in l {
		s += v
	}
	return s
}

fn size(l []int) int {
	return l.len
}

fn run(mut o ?[]int) string {
	if o != none {
		println(o)
		return '${o} ${o.str()}'
	}
	return 'no'
}

fn main() {
	mut p := ?[]int([1, 2])
	mut n := ?[]int(none)
	println(run(mut p))
	println(total(p))
	println(run(mut n))
	println(total(n))
}
