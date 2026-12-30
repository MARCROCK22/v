fn main() {
	x := unsafe { [1, 2].map(it * 2) }
	y := if true { [1].map(it + 1) } else { [0] }
	z := [[1, 2].map(it * 2)]
	println(x)
	println(y)
	println(z)
}
