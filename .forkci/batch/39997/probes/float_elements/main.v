fn main() {
	z := 0.0
	nan := z / z
	a := [0.0, 1.5, -0.0]!
	println(a.index(-0.0))
	println(a.last_index(0.0))
	println(a.contains(-0.0))
	println(a.contains(2.5))
	b := [nan, 1.0]!
	println(b.index(nan))
	println(b.last_index(nan))
	println(b.contains(nan))
	println(b.index(1.0))
}
