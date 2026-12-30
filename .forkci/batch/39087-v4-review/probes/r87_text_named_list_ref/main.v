fn show(mut a &[]int) {
	println(a)
	println('${a}')
	println(a.str())
}

fn main() {
	mut l := [1, 2]
	mut v := &l
	show(mut v)
}
