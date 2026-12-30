struct Counter {
mut:
	n int
}

fn two(mut c Counter) (Counter, int) {
	return c, 1
}

fn first(mut nums []int) (int, int) {
	for mut x in nums {
		return x, 1
	}
	return 0, 0
}

fn main() {
	mut c := Counter{
		n: 3
	}
	old, step := two(mut c)
	c.n += step
	println(old.n)
	mut nums := [4, 2]
	a, b := first(mut nums)
	println(a + b)
}
