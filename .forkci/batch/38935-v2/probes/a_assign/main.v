type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn (i Id) tag() string {
	return 'tag-${int(i)}'
}

struct Holder[T] {
	value T
}

fn (h Holder[T]) all() []T {
	return [h.value]
}

fn run[T](x T) []T {
	return [x, x]
}

fn by_name[T](x T) map[string]T {
	return {
		'k': x
	}
}

fn opt[T](x T) ?T {
	return x
}

fn opts[T](x T) ?[]T {
	return [x]
}

fn res[T](x T) ![]T {
	return [x]
}

fn fixed[T](x T) [2]T {
	return [x, x]!
}

fn boxed[T](x T) Holder[T] {
	return Holder[T]{x}
}

fn both[T](x T) ([]T, int) {
	return [x], 1
}

fn name[T](_ T) string {
	return T.name
}

fn plain() []Id {
	return [Id(1), Id(2)]
}

fn main() {
	mut a := []Id{}
	a = run(Id(3))
	println(a)
	a << run(Id(4))
	println(a)
	println(a == run(Id(3)))
	println(run(Id(3)) == [Id(3), Id(3)])
}
