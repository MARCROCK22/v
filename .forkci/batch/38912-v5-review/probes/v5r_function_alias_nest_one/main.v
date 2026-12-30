fn one() int {
	return 1
}

fn two() int {
	return 2
}

type Get = fn () int

fn show(v Get) string {
	return '${v()}'
}

fn main() {
	mut x := Get(one)
	f := fn [mut x] () {
		g := fn [mut x] () {
			old := x
			n := 1
			x = Get(two)
			println('${show(old)} ${show(x)} ${n}')
		}
		g()
	}
	f()
}
