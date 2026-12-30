fn show(mut o ?[]int) {
	if o != none {
		println(o)
		print(o)
		println('')
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
}
