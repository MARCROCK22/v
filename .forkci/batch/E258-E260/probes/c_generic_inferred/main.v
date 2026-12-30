fn first[T](list []T) ?T {
	if list.len > 0 {
		return list[0]
	}
	return none
}

const x = first([3, 4]) or { 9 }

fn main() {
	println(x)
}
