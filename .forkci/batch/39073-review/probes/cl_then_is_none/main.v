fn num(o ?int) int {
	return o or { -1 }
}

fn maybe(n int) ?int {
	if n < 0 {
		return none
	}
	return n
}

fn dec(mut o ?int) {
	v := o or { return }
	if v > 0 {
		o = v - 1
	} else {
		o = none
	}
}

fn clear(mut o ?int) {
	o = none
}

fn main() {
	mut o := maybe(3)
	if o == none {
		return
	}
	clear(mut o)
	println(if o == none { 'none' } else { 'value' })
}
