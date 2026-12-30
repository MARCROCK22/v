fn apply(x int, f fn (int) int) int {
	return f(x)
}


fn main() {
	mut a, mut b := [0, 0]!, [0, 0]!
	apply(2, |x| a[1] + apply(x, fn [mut a] (y int) int {
		a[0] += y
		return y
	}))
	println('literal last ${a}')
	apply(2, |x| apply(x, fn [mut b] (y int) int {
		b[0] += y
		return y
	}) + b[1])
	println('literal first ${b}')
}
