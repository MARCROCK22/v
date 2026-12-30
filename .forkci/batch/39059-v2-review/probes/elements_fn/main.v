enum Color {
	red
	blue
}

type Id = int

fn kind[T](list ...T) string {
	return '${T.name} ${list.len}'
}

fn last[T](list ...T) T {
	return list[list.len - 1]
}

fn main() {
	println(kind(Color.red, .blue))
	println(kind(Id(1), Id(2)))
	println(kind(`a`, `b`))
	println(last(i64(1), 5000000000))
	println(last(u8(1), 255))
	println(last(1.5, 2))
	println(last([1, 2], [3])[0])
	println(last({
		'k': 1
	}, {
		'k': 2
	})['k'])
	println(last((3 + 4) * 2, last(1, 2), last(3)))
}
