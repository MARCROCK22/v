type Value = int | string

fn main() {
	x := Value('abc')
	if x is string {
		f := fn () {
			x := 9
			println(x + 1)
		}
		f()
		println(x.len)
	}
}
