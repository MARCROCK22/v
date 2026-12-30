type Num = int | string

fn main() {
	mut all := [Num(3)]
	for mut a in all {
		f := fn [a] () int {
			if a is int {
				return a + 1
			}
			return 0
		}
		println(f())
	}
}
