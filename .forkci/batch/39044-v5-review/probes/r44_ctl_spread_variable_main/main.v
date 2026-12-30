fn main() {
	mut lists := [][]int{}
	for x in [1, 2] {
		lists << [...[7], x]
	}
	println(lists)
}
