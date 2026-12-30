type Value = int | string

fn main() {
	x := Value('abc')
	if x is string {
		f := fn () {
			for x, text in ['a', 'b'] {
				println('${x + 1} ${text}')
			}
		}
		f()
		println(x.len)
	}
}
