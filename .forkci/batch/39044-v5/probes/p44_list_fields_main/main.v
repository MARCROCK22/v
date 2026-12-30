fn main() {
	mut a := [1, 2]
	for mut x in a {
		l := []int{len: x, init: x}
		println(l)
		m := []int{len: 2, cap: x + 2, init: x + index}
		println(m)
	}
}
