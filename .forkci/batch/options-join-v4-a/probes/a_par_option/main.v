fn show(mut o ?[]int) {
	p := &o
	if v := *p {
		println(v)
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
}
