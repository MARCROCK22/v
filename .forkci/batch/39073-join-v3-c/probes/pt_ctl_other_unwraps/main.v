fn show(mut o ?[]int) {
	if v := o {
		println(v)
	}
	w := o or { return }
	println('${w}')
	if mut x := o {
		x << 3
		println(x)
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
}
