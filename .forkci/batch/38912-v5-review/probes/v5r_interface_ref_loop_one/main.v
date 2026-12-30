struct Item {
	n int
}

interface Getter {
	get() int
}

fn (i Item) get() int {
	return i.n
}

fn show(v &Getter) string {
	return '${v.get()}'
}

fn main() {
	a := &Getter(Item{1})
	b := &Getter(Item{2})
	mut xs := [unsafe { a }]
	for mut x in xs {
		old := x
		n := 1
		x = unsafe { b }
		println('${show(old)} ${show(x)} ${n}')
	}
	println(show(xs[0]))
}
