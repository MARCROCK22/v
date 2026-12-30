struct Item {
	n int
}

fn show(v map[string]&Item) string {
	x := v['k'] or { return '-' }
	return '${x.n}'
}

fn run(mut x map[string]&Item, other map[string]&Item) {
	old := x
	n := 1
	x = other
	println('${show(old)} ${show(x)} ${n}')
}

fn main() {
	a := &Item{
		n: 1
	}
	b := &Item{
		n: 2
	}
	mut x := {
		'k': a
	}
	run(mut x, {
		'k': b
	})
	println(show(x))
}
