struct Item {
	n int
}

interface Getter {
	get() int
}

fn (i Item) get() int {
	return i.n
}

fn show(v ?Getter) string {
	x := v or { return 'none' }
	return '${x.get()}'
}

fn main() {
	mut x := ?Getter(Item{1})
	f := fn [mut x] () {
		old := x
		n := 1
		x = ?Getter(Item{2})
		println('${show(old)} ${show(x)} ${n}')
	}
	f()
	println(show(x))
}
