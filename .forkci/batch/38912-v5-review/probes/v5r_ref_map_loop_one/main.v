struct Item {
	n int
}

fn show(v map[string]&Item) string {
	x := v['k'] or { return '-' }
	return '${x.n}'
}

fn main() {
	a := &Item{
		n: 1
	}
	b := &Item{
		n: 2
	}
	mut xs := [{
		'k': a
	}]
	for mut x in xs {
		old := x
		n := 1
		x = {
			'k': b
		}
		println('${show(old)} ${show(x)} ${n}')
	}
	println(show(xs[0]))
}
