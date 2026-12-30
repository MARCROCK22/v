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
	println(count('a', none))
	println(count('a', 'b', none, 'c'))
	println(count(4, none, 5))
}
