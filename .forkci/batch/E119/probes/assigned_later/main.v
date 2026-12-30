fn show(mut o ?[]int) {
	if o != none {
		mut p := &[]int{}
		p = &o
		println(p.len)
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
}
