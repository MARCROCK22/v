fn sum(list []int) int {
	mut n := 0
	for x in list {
		n += x
	}
	return n
}

fn main() {
	a := [1, 2]
	println(sum([
		a[0]
			+ a[1]
			+ a[0]
		-1
	]))
}
