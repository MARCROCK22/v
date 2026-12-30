fn main() {
	mut all := [[4, 5]!]
	for mut a in all {
		f := fn [a] () [2]int {
			return a
		}
		println(f())
	}
}
