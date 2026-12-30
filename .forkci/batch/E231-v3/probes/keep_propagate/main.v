fn first(list []int) !int {
	return list[0] or { return error('empty') }
}

fn second(list []int) ?int {
	return list[1]?
}

fn main() {
	println(first([4]) or { 0 })
	first([]int{}) or { println(err) }
	println(second([4]) or { -1 })
	println(second([4, 5]) or { -1 })
}
