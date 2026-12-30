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

fn text(v Get) string {
	return '${v()}'
}

fn main() {
	mut x := ?Get(one)
	f := fn [mut x] () {
		if x != none {
			old := x
			n := 1
			println('${text(old)} ${text(x)} ${n}')
		}
		x = ?Get(two)
		println(show(x))
	}
	f()
}
