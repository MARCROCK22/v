struct Item {
	n int
}

fn run[T](first T, other T) []T {
	mut x := unsafe { first }
	f := fn [mut x, other] [T]() []T {
		old := x
		n := 1
		x = unsafe { other }
		return if n == 1 { [old, x] } else { []T{} }
	}
	return f()
}

fn main() {
	println(run[Item](Item{1}, Item{2}).map(it.n))
}
