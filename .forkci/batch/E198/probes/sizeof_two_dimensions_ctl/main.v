fn main() {
	a := [2][2]int{init: [2]int{init: 5}}
	println(a[1][1])
	b := [2][2]int{init: [2]int{init: index + 3}}
	println(b[1][0])
	println(b[1][1])
	c := [2][4]int{init: [4]int{init: index}}
	println(c[1][3])
	d := [2][2]int{init: [index, 8]!}
	println(d[1][0])
	println(d[1][1])
}
