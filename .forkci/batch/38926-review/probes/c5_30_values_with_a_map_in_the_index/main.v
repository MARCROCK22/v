fn twice(n int) int {
	return n * 2
}

fn thrice(n int) int {
	return n * 3
}

fn main() {
	values := [10, 20, 30]
	fns := [twice, thrice]
	println(values[{'a': 1}['a']])
	println(values[map[string]int{}.len])
	println(values[{'a': 1}.len])
	println(fns[{'a': 1}.len](5))
	println(fns[map[string]int{}.len](5))
	println(values[[1, 2].len])
	println(values[[]int{len: 1}.len])
	println(values[[2]int{}.len])
	table := {'k': {'z': 3}}
	println(table['k']['z'])
}
