fn run[T](x T, y T) []T {
	outer := fn [y] [T](x T) []T {
		inner := fn [y] [T](z T) []T {
			return [z, y]
		}
		return inner[T](x)
	}
	return outer[T](x)
}

fn both[T](x T) [][]T {
	pair := fn [T](x T) []T {
		return [x, x]
	}
	two := fn [pair] [T](x T) [][]T {
		return [pair(x), pair[T](x)]
	}
	return two[T](x)
}

fn main() {
	println(run(1, 2))
	println(run('a', 'b'))
	println(both(1))
	println(both('s'))
}
