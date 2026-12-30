fn show(mut o ?[]int) {
	if mut l := o {
		p := &l
		println(p.len)
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
}
