fn half(x f64) f64 {
	return x / 2
}

fn call(println fn (f64) f64) f64 {
	return println(5)
}

fn main() {
	x := call(half)
	assert x == 2.5
}
