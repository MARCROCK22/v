fn show(a []int) {
	println(a)
	println(a.str())
	println('${a}')
}

fn main() {
	mut a := [1]
	a << 2
	println(a.str())
	show(a)
}
