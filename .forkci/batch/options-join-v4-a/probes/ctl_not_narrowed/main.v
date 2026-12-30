fn show(mut o ?[]int) {
	p := &o
	println(*p == none)
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
}
