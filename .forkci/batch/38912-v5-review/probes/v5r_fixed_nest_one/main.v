fn show(v [2]int) string {
	return '${v[0]}${v[1]}'
}

fn main() {
	mut x := [1, 2]!
	f := fn [mut x] () {
		g := fn [mut x] () {
			old := x
			n := 1
			x = [3, 4]!
			println('${show(old)} ${show(x)} ${n}')
		}
		g()
	}
	f()
}
