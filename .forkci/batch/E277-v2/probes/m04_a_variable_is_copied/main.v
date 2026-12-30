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

fn main() {
	mut n := 1
	println(apply(2, |x| n + apply(x, fn [mut n] (y int) int {
		n += y
		return n
	}) + n))
	println(n)
	mut xs := [1]
	println(apply(2, |x| apply(x, fn [mut xs] (y int) int {
		xs << y
		return xs.len
	}) + xs.len))
	println(xs)
	println(apply(2, |x| xs.len + apply(x, fn [mut xs] (y int) int {
		xs << y
		return xs.len
	})))
	println(xs)
	mut words := {
		'a': 1
	}
	println(apply(2, |x| apply(x, fn [mut words] (y int) int {
		words = {
			'b': y
			'c': y
		}
		return words.len
	}) + words.len))
	println(words)
}
