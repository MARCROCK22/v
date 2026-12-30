type Value = int | string

fn main() {
	x := Value('abc')
	if x is string {
		handle := spawn fn (x int) int {
			return x + 1
		}(4)
		println(handle.wait())
		println(x.len)
	}
}
