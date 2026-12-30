fn main() {
	mut nums := [1, 2]
	for mut x in nums {
		mut all := [][2]int{}
		all << [x, x]!
		println(all)
	}
}
