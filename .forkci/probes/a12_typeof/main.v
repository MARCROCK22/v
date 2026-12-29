fn run[T](x T) {
	pair := fn [T](x T) []T {
		return [x, x]
	}
	one := fn [T](x T) T {
		return x
	}
	add := fn [x] [T](y T) map[string]T {
		return {
			'a': x
			'b': y
		}
	}
	println(typeof(pair).name)
	println(typeof(one).name)
	println(typeof(add).name)
	r := pair[T](x)
	println(typeof(r).name)
	println(typeof(add(x)).name)
}

fn main() {
	run(1)
	run('s')
}
