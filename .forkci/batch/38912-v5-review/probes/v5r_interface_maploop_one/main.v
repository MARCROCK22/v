struct Item {
	n int
}

interface Getter {
	get() int
}

fn (i Item) get() int {
	return i.n
}

fn show(v Getter) string {
	return '${v.get()}'
}

fn main() {
	mut xs := {
		'k': Getter(Item{1})
	}
	for _, mut x in xs {
		old := x
		n := 1
		x = Getter(Item{2})
		println('${show(old)} ${show(x)} ${n}')
	}
}
