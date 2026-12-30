fn main() {
	first := [7, 8]
	mut lists := [][]int{}
	lists << [1, ...first]
	println(lists)
}
