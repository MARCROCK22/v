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

fn text(v Getter) string {
	return '${v.get()}'
}

fn main() {
	mut x := ?Getter(Item{1})
	f := fn [mut x] () {
		if x != none {
			old := x
			n := 1
			println('${text(old)} ${text(x)} ${n}')
		}
		x = ?Getter(Item{2})
		println(show(x))
	}
	f()
}
