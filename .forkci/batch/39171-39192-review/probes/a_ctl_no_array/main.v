fn sum(list []int) int {
	mut n := 0
	for x in list {
		n += x
	}
	return n
}

fn main() {
	a := [1]
	b := [10, 20]
	c := [100, 200, 300]
	x := a[0]
		+ b[1]
		+ c[2]
	println(x)
	println(a[0]
		+ b[1]
		+ c[2])
	println(sum([1])
		+ b[1]
		- c[2])
}
