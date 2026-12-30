fn show(mut o []int) {
	p := &o
	println(*p)
}

fn main() {
	mut o := [1, 2]
	show(mut o)
}
