fn show(mut a &[2]int) {
	println(a.str() == '${a}')
}

fn main() {
	mut l := [1, 2]!
	mut v := unsafe { &l }
	show(mut v)
}
