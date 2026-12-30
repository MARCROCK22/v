type Value = int | string

fn main() {
	x := Value('abc')
	if x is string {
		f := fn () {
			for x := 0; x < 2; x++ {
				println(x + 1)
			}
		}
		f()
		println(x.len)
	}
}
