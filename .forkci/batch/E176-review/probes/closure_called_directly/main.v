type Value = int | string

fn main() {
	x := Value('abc')
	if x is string {
		fn (x int) {
			println(x + 1)
		}(4)
		println(x.len)
	}
}
