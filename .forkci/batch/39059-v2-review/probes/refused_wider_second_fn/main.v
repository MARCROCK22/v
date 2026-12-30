fn last[T](list ...T) T {
	return list[list.len - 1]
}

fn main() {
	big := i64(5000000000)
	println(last(1, big))
}
