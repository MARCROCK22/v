fn main() {
	mut nums := [1, 2]
	for mut x in nums {
		f := [2]int{init: x}
		println(f)
	}
}
