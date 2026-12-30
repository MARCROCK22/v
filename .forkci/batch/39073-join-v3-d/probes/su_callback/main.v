type Value = int | string

struct Box[T] {
	value T
}

fn list[T](x T, l []T) string {
	return '${T.name} ${l.len}'
}

fn list_first[T](l []T, x T) string {
	return '${T.name} ${l.len}'
}

fn nested[T](x T, l [][]T) string {
	return '${T.name} ${l.len}'
}

fn table[T](x T, m map[string]T) string {
	return '${T.name} ${m.len}'
}

fn callback[T](x T, f fn (T) string) string {
	return '${T.name} ${f(x)}'
}

fn boxed[T](x T, b Box[T]) string {
	return T.name
}

fn many[T](x T, l ...T) string {
	return '${T.name} ${l.len}'
}

fn pair[T](x T, y T) string {
	return T.name
}

fn two[T, U](x T, y U, l []U) string {
	return '${T.name} ${U.name} ${l.len}'
}

fn sum[T](x T, l []T) int {
	mut n := 0
	for v in l {
		n += number(v)
	}
	return n + number(x)
}

fn number[T](x T) int {
	$if T is $option {
		y := x or { return -1 }
		return int(y)
	} $else $if T is int {
		return x
	} $else {
		return -9
	}
}

fn run[T](v T, f fn (T) string) {
	if v is int {
		println(callback(v, f))
	}
}

fn main() {
	run(Value(3), fn (v Value) string {
		return if v is int { 'int' } else { 'other' }
	})
}
