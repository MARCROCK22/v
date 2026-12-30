fn show(mut o ?[]int) {
	if o != none {
		n := o.clone()
		println(n)
		println([o, o])
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
}
