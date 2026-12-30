fn show() {
	mut o := ?[]int([1, 2])
	if o == none {
		return
	}
	p := &o
	println(p.len)
}

fn main() {
	show()
}
