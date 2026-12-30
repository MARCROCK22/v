fn count[T](name T, values ...?T) string {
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
	println(count[string]('a', 'b', none, 'c'))
	println(count[int](4, none, 5))
}
