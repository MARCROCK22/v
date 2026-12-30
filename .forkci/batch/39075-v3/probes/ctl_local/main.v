fn show(o ?[]int) {
	if o != none {
		println(o)
	}
}

fn list(mut o []int) {
	println(o)
	println('${o}')
}

fn main() {
	mut o := ?[]int([1, 2])
	if o != none {
		println(o)
		println('${o}')
	}
	println(o)
	show(o)
	mut l := [3]
	list(mut l)
}
