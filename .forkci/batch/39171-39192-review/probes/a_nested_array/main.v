fn sum(list []int) int {
	mut n := 0
	for x in list {
		n += x
	}
	return n
}

fn main() {
	values := [
		sum([
			1,
			2,
		])
			+ 1
	]
	println(values)
}
