fn main() {
	x := [1, 2, 3]!
	f := fn [x] () []int {
		old := x
		n := 1
		println('${old[0]} ${old[2]} ${n}')
		return x[..].clone()
	}
	println(f())
}
