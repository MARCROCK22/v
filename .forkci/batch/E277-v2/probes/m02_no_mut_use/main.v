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

fn reads(mut xs []int) int {
	return apply(2, |x| x + xs.len + apply(x, |y| y + xs[0]))
}

fn reads_in_a_literal(mut xs []int) int {
	return apply(2, |x| x + xs.len + apply(x, fn [xs] (y int) int {
		return y + xs[0]
	}))
}

fn main() {
	mut xs := [5]
	println(reads(mut xs))
	println(reads_in_a_literal(mut xs))
	println(xs)
}
