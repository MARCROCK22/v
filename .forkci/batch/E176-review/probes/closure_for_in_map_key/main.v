type Value = int | string

fn main() {
	x := Value(4)
	if x is int {
		f := fn () {
			for x, count in {'ab': 1} {
				println(x.len + count)
			}
		}
		f()
		println(x + 1)
	}
}
