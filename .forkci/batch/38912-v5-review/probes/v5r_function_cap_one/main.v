fn one() int {
	return 1
}

fn two() int {
	return 2
}

fn show(v fn () int) string {
	return '${v()}'
}

fn main() {
	mut x := one
	f := fn [mut x] () {
		old := x
		n := 1
		x = two
		println('${show(old)} ${show(x)} ${n}')
	}
	f()
	println(show(x))
}
