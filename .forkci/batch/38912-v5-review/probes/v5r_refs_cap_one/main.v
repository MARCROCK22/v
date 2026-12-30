struct Item {
	n int
}

fn show(v []&Item) string {
	return '${v.len}${v[0].n}'
}

fn main() {
	a := &Item{
		n: 1
	}
	b := &Item{
		n: 2
	}
	mut x := [a]
	f := fn [mut x, a, b] () {
		old := x
		n := 1
		x = [b, b]
		println('${show(old)} ${show(x)} ${n}')
	}
	f()
	println(show(x))
}
