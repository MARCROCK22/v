fn main() {
	mut l := [1, 2]!
	mut v := unsafe { &l }
	show := fn (mut a &[2]int) {
		println(a.str() == '${a}')
	}
	show(mut v)
}
