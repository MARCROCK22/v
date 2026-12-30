fn main() {
	mut nums := [1, 2]
	for mut x in nums {
		println([1, 2].filter(it == x))
	}
}
