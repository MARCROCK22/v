fn size(o ?[]int) int {
	l := o or { return -1 }
	return l.len
}

fn clear(mut o ?[]int) {
	o = none
}

fn main() {
	mut o := ?[]int([1, 2])
	if o == none {
		return
	}
	clear(mut o)
	println(size(o))
}
