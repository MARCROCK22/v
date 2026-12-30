type Value = int | string

fn main() {
	x := Value('abc')
	if x is string {
		f := fn [x] () int {
			return x.len
		}
		println(f())
		println(x.len)
	}
}
