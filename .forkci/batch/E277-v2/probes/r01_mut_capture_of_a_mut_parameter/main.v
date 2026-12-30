fn apply(x int, f fn (int) int) int {
	return f(x)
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

fn no_other_use(mut xs []int) int {
	return apply(2, |x| apply(x, fn [mut xs] (y int) int {
		xs << y
		return y
	}))
}

fn main() {
	mut a, mut b, mut c := [1], [1], [1]
	literal_last(mut a)
	println('literal last ${a}')
	literal_first(mut b)
	println('literal first ${b}')
	no_other_use(mut c)
	println('no other use ${c}')
}
