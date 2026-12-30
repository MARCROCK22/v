fn show(mut o ?[]int) {
	if o != none {
		mut p := &o
		p << 3
		println(p.len)
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
	if o != none {
		println(o.len)
	}
}
