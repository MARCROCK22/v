type Value = int | string

fn main() {
	x := Value('abc')
	if x is string {
		f := fn (x int) int {
			return x + 1
		}
		println(f(4))
		println(x.len)
	}
}
