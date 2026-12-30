type Value = int | string

fn main() {
	x := Value('abc')
	if x is string {
		f := fn () {
			mut x := 5
			x = 7
			println(x + 1)
		}
		f()
		println(x.len)
	}
}
