type Value = int | string

fn main() {
	x := Value('abc')
	if x is string {
		f := fn () {
			for x in 4 .. 6 {
				println(x + 1)
			}
		}
		f()
		println(x.len)
	}
}
