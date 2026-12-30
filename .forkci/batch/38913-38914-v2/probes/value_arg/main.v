fn twice(x int) int {
	return x * 2
}

fn gtwice[T](x T) T {
	return x * 2
}

fn sum[T](a T, b T) T {
	return a + b
}

fn main() {
	mut l := [1, 2]
	for mut x in l {
		println(twice(dump(x)))
		println(gtwice(dump(x)))
		println(sum(dump(x), x))
		println(sum(x, dump(dump(x))))
	}
}
