fn show(mut o ?[]int) {
	if o == none {
		println(0)
	} else {
		p := &o
		println(p.len)
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
}
