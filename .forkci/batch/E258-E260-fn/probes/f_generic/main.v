fn first[T](list []T) ?T {
	if list.len > 0 {
		return list[0]
	}
	return none
}

fn main() {
	x := first[string]([]string{}) or { 'none' }
	println(x)
}
