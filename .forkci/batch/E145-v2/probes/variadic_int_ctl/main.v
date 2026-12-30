fn count[T](name T, values ...?int) string {
	mut some := 0
	for v in values {
		if _ := v {
			some++
		}
	}
	return '${name} ${values.len} ${some}'
}

fn main() {
	println(count[string]('a', none))
	println(count[string]('a', 1, none, 2))
}
