type Value = int | string

fn run(f fn (int) int) int {
	return f(4)
}

fn main() {
	x := Value('abc')
	if x is string {
		println(run(fn (x int) int {
			y := x + 1
			return y
		}) + x.len)
	}
}
