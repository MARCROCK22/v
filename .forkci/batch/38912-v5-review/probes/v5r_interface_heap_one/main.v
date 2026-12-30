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

struct Keep {
mut:
	p &Getter = unsafe { nil }
}

fn run(mut keep Keep) {
	mut x := Getter(Item{1})
	keep.p = &x
	old := x
	n := 1
	x = Getter(Item{2})
	println('${show(old)} ${show(x)} ${n}')
}

fn main() {
	mut keep := Keep{}
	run(mut keep)
	println(show(*keep.p))
}
