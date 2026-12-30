fn count[U](list ...U) int {
	return list.len
}

fn main() {
	println(count('a', 'b'))
}
