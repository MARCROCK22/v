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
	mut x := Getter(Item{1})
	run := fn (mut x Getter, other Getter) {
		old := x
		n := 1
		x = other
		println('${show(old)} ${show(x)} ${n}')
	}
	run(mut x, Getter(Item{2}))
	println(show(x))
}
