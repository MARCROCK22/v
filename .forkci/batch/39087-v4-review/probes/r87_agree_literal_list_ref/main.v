fn main() {
	mut l := [1, 2]
	mut v := &l
	show := fn (mut a &[]int) {
		println(a.str() == '${a}')
	}
	show(mut v)
}
