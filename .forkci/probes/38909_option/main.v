fn run[T](x T, ok bool) ?[]T {
	pair := fn [T](x T, ok bool) ?[]T {
		if !ok {
			return none
		}
		return [x, x]
	}
	return pair[T](x, ok)
}

fn main() {
	println(run(2, true) or { [] })
	run(2, false) or { println('none') }
}
