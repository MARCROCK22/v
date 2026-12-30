fn size[T](value ?T, items map[string]T) int {
	_ := value or { return items.len }
	return -1
}

fn main() {
	println(size(none, {}))
}
