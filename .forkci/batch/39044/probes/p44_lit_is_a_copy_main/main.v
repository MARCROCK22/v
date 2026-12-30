fn main() {
	mut a := [1, 2]
	mut lists := [][]int{}
	for mut x in a {
		lists << [x]
		x = 5
	}
	println(lists)
	println(a)
}
