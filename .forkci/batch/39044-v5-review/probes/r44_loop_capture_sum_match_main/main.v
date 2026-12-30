type Num = int | string

fn main() {
	mut all := [Num(3)]
	for mut a in all {
		f := fn [a] () int {
			return match a {
				int { a + 1 }
				string { a.len }
			}
		}
		println(f())
	}
}
