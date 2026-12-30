fn main() {
	mut nums := [1, 2]
	for mut x in nums {
		f := fn [x] () int {
			return x + 1
		}
		println(f())
	}
}
