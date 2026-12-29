type Id = int

fn (i Id) str() string {
	return "Id(${int(i)})"
}

fn apply[A, B](f fn (A) B, x A) B {
	return f(x)
}

fn run[T](x T) {
	pair := fn [T](x T) []T {
		return [x, x]
	}
	println(pair[T](x))
	r := pair[T](x)
	println(r[0])
	println(apply(pair, x))
	one := fn [T](x T) T {
		return x
	}
	println(apply(one, x))
}

fn main() {
	run(Id(2))
}
