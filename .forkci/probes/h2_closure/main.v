fn make_adder[T](n T) fn (T) T {
	return fn [n] [T](x T) T {
		return x + n
	}
}

fn unused_adder[T](n T) fn (T) T {
	return fn [n] [T](x T) T {
		return x + n
	}
}

fn generic() int {
	return 3
}

fn main() {
	println(make_adder(generic())(4))
	println(make_adder('a')('b'))
}
