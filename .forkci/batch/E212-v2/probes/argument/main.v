fn sum(values []int) int {
	mut total := 0
	for value in values {
		total += value
	}
	return total
}

fn main() {
	values := sum([1 -2])
	println(values)
}
