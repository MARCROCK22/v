type Num = int | string

fn main() {
	mut all := [Num(3)]
	for mut a in all {
		f := fn [a] () bool {
			b := a
			return b is int
		}
		println(f())
	}
}
