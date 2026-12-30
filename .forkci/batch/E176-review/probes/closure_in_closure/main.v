type Value = int | string

fn main() {
	x := Value('abc')
	if x is string {
		f := fn (x int) int {
			g := fn (x string) int {
				return x.len
			}
			return x + g('ab')
		}
		println(f(4))
		println(x.len)
	}
}
