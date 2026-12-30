fn first[T](list []T) ?T {
	if list.len > 0 {
		return list[0]
	}
	return none
}

const x = first[string]([]string{}) or { 'none' }

fn main() {
	println(x)
}
