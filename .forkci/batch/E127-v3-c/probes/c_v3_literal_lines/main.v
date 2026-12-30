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
			+ sum([
				2
				-3
			])
			+ 5
		-1
	]
	println(values)
}
