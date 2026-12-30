type Value = int | string

fn main() {
	x := Value('abc')
	if x is string {
		f := fn () {
			for n in [1, 2] {
				println(n + 1)
			}
		}
		f()
		println(x.len)
	}
}
