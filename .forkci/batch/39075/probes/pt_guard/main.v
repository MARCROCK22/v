fn show(mut o ?[]int) {
	if o == none {
		return
	}
	println(o)
	println('${o}')
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
}
