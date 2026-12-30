fn same[T](x T) T {
	return x
}

fn main() {
	println(same([1, 2, 3]!)[1..].map(it * 2))
	println(same(['a', 'b']!)[0..].join('-'))
}
