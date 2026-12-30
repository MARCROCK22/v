fn apply(x int, f fn (int) int) int {
	return f(x)
}

fn grow(mut xs []int, x int) int {
	xs << x
	return x
}

fn set(mut xs [2]int, x int) int {
	xs[0] = x
	return x
}

fn literal_last(mut xs []int) int {
	return apply(2, |x| xs.len + apply(x, fn [mut xs] (y int) int {
		xs << y
		return y
	}))
}

fn literal_first(mut xs []int) int {
	return apply(2, |x| apply(x, fn [mut xs] (y int) int {
		xs << y
		return y
	}) + xs.len)
}

fn literal_between(mut xs []int) int {
	return apply(2, |x| xs.len + apply(x, fn [mut xs] (y int) int {
		xs << y
		return y
	}) + xs.len)
}

fn call_last(mut xs []int) int {
	return apply(2, |x| xs.len + grow(mut xs, x))
}

fn call_first(mut xs []int) int {
	return apply(2, |x| grow(mut xs, x) + xs.len)
}

fn call_alone(mut xs []int) int {
	return apply(2, |x| grow(mut xs, x))
}

fn inner_lambda_last(mut xs []int) int {
	return apply(2, |x| xs.len + apply(x, |y| grow(mut xs, y)))
}

fn inner_lambda_first(mut xs []int) int {
	return apply(2, |x| apply(x, |y| grow(mut xs, y)) + xs.len)
}

fn main() {
	mut a0 := [1]
	literal_last(mut a0)
	println('literal_last ${a0}')
	mut a1 := [1]
	literal_first(mut a1)
	println('literal_first ${a1}')
	mut a2 := [1]
	literal_between(mut a2)
	println('literal_between ${a2}')
	mut a3 := [1]
	call_last(mut a3)
	println('call_last ${a3}')
	mut a4 := [1]
	call_first(mut a4)
	println('call_first ${a4}')
	mut a5 := [1]
	call_alone(mut a5)
	println('call_alone ${a5}')
	mut a6 := [1]
	inner_lambda_last(mut a6)
	println('inner_lambda_last ${a6}')
	mut a7 := [1]
	inner_lambda_first(mut a7)
	println('inner_lambda_first ${a7}')
}
