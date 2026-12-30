fn same[T](x T) T {
	return x
}

fn total(list []int) int {
	mut sum := 0
	for x in list {
		sum += x
	}
	return sum
}

fn part[T](s T) int {
	return total(same(s)[1..])
}

fn main() {
	println(part([1, 2, 3]))
}
