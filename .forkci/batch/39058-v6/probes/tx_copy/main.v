fn num(o ?int) int {
	return o or { -1 }
}

fn maybe(n int) ?int {
	if n < 0 {
		return none
	}
	return n
}


fn main() {
	f := fn (o ?int) string {
		if o == none {
			return 'none'
		}
		x := o
		return '${x} ${typeof(x).name}'
	}
	println(f(3))
	println(f(none))
}
