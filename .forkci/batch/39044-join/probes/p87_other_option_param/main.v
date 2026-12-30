fn show(mut a ?[]int) {
	if a != none {
		println(a.str())
	}
	println(a.str() == '${a}')
}

fn main() {
	mut a := ?[]int([1, 2])
	show(mut a)
}
