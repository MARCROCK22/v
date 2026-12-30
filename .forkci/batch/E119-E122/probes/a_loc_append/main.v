fn show() {
	mut o := ?[]int([1, 2])
	if o != none {
		mut p := &o
		p << 3
		println(p.len)
	}
}

fn main() {
	show()
}
