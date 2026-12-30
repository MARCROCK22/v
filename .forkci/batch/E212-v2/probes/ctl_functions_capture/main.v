fn count[T](values []T) int {
	return values.len
}

fn main() {
	n := 5
	list := [fn [n] () int {
		return n + 1
	}]
	println(list[0]())
	println(count([fn [n] () int {
		return n + 1
	}]))
}
