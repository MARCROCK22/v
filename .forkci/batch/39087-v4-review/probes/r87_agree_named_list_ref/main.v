fn show(mut a &[]int) {
	println(a.str() == '${a}')
}

fn main() {
	mut l := [1, 2]
	mut v := &l
	show(mut v)
}
