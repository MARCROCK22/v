fn one() int {
	return 1
}

fn two() int {
	return 2
}

type Get = fn () int

fn show(v ?Get) string {
	x := v or { return 'none' }
	return '${x()}'
}

fn main() {
	mut x := ?Get(one)
	f := fn [mut x] () {
		old := x
		n := 1
		x = ?Get(two)
		println('${show(old)} ${show(x)} ${n}')
	}
	f()
	println(show(x))
}
