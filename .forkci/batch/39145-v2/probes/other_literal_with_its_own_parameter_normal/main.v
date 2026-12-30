struct Point {
	x int
}

fn run[A](callback fn (A), value A) {
	callback(value)
}

fn show(x int) {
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
