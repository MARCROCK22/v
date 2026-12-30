fn main() {
	a := [4]int{init: index * 2}
	println(a[0])
	println(a[3])
	b := [2 * 2]int{init: index + 1}
	println(b.len)
	println(b[3])
	n := 5
	c := [2]int{init: n + index}
	println(c[1])
}
