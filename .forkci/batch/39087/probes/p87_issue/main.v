fn show(mut a []int) {
	a << 2
	println(a)
	println(a.str())
	println('${a}')
}

fn main() {
	mut a := [1]
	show(mut a)
}
