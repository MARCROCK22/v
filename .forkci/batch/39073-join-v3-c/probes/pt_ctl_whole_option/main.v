fn show(mut o ?[]int) {
	println(o)
	println('${o}')
	o = none
	println(o)
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
}
