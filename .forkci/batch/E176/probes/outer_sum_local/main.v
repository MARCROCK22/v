type Value = int | string

fn main() {
	x := Value('abc')
	if x is string {
		f := fn () {
			x := Value(5)
			if x is int {
				println(x + 1)
			}
		}
		f()
		println(x.len)
	}
}
