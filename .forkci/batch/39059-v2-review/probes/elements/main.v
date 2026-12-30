struct Receiver {
	n int = 7
}

enum Color {
	red
	blue
}

type Id = int

fn (r Receiver) kind[T](list ...T) string {
	return '${T.name} ${list.len}'
}

fn (r Receiver) last[T](list ...T) T {
	return list[list.len - 1]
}

fn main() {
	r := Receiver{}
	println(r.kind(Color.red, .blue))
	println(r.kind(Id(1), Id(2)))
	println(r.kind(`a`, `b`))
	println(r.last(i64(1), 5000000000))
	println(r.last(u8(1), 255))
	println(r.last(1.5, 2))
	println(r.last([1, 2], [3])[0])
	println(r.last({
		'k': 1
	}, {
		'k': 2
	})['k'])
	println(r.last((3 + 4) * 2, r.last(1, 2), r.last(3)))
}
