fn show(v [2]int) string {
	return '${v[0]}${v[1]}'
}

fn main() {
	mut xs := [[1, 2]!]
	for mut x in xs {
		old := x
		n := 1
		x = [3, 4]!
		println('${show(old)} ${show(x)} ${n}')
	}
	println(show(xs[0]))
}
