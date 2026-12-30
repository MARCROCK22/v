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
	mut x := unsafe { a }
	f := fn [mut x, a, b] () {
		old := x
		n := 1
		x = unsafe { b }
		println('${show(old)} ${show(x)} ${n}')
	}
	f()
	println(show(x))
}
