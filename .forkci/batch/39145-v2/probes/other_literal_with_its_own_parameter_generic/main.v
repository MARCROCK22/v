struct Point {
	x int
}

fn run[A](callback fn (A), value A) {
	callback(value)
}

fn show[T](x T) {
	run(fn [M](m M) {
		$for item in M.fields {
			println(item.name)
		}
	}, Point{})
	println(x)
}

fn main() {
	show(1)
}
