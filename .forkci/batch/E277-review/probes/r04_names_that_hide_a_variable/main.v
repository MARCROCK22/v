fn apply(x int, f fn (int) int) int {
	return f(x)
}


fn main() {
	n, x, y := 100, 200, 300
	// The inner parameter hides `n`, and the outer body uses the variable.
	println([1, 2].map(|n| n + 1).len + n)
	println(apply(2, |x| apply(3, |n| x + n) + n))
	println(apply(2, |x| apply(3, |x| x + n)))
	println(apply(2, |x| if m := maybe(x) { apply(3, |y| m + y + n) } else { n }))
	println(x + y)
}

fn maybe(x int) ?int {
	return x
}
