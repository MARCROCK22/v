fn show(mut o ?[]int) {
	if o != none {
		p := &o
		o << 3
		println(p.len)
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
	println(o or { []int{} })
}
