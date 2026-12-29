type Id = int

fn (i Id) str() string {
	return "Id(${int(i)})"
}

fn run[T](x T) {
	pair := fn [T](x T) []T {
		return [x, x]
	}
	println(pair(x))
	r := pair(x)
	println(r)
	println(r[0])
	one := fn [T](x T) T {
		return x
	}
	println(one(x))
	println(one[T](x))
	v := one[T](x)
	println(v)
	m := fn [T](x T) map[string]T {
		return {
			'a': x
		}
	}
	println(m(x))
}

fn main() {
	run(Id(2))
}
