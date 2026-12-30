struct Bag[T] {
mut:
	items []T
}

fn run[T](x T) {
	f := fn [T](x T) []T {
		return [x, x]
	}
	mut b := Bag[T]{}
	t := spawn f(x)
	b.items = t.wait()
	println(b.items)
}

fn main() {
	run(1)
	run('s')
}
