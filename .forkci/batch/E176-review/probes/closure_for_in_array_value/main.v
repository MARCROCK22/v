type Value = int | string

fn for_all(list []int) int {
	mut sum := 0
	for x in list {
		sum += x
	}
	return sum
}

fn main() {
	x := Value('abc')
	if x is string {
		f := fn () {
			numbers := for_all([1, 2])
			println(numbers)
		}
		f()
		println(x.len)
	}
}
