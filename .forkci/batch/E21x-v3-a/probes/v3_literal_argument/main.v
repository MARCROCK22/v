fn sum(list []int) int {
	mut n := 0
	for x in list {
		n += x
	}
	return n
}

fn main() {
	values := [
		1
			+ sum([1, 2])
			+ sum([3])
	]
	println(values)
}
