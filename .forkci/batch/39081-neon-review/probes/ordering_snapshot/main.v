type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

interface Shown {
	str() string
}

struct Holder[T] {
	value T
}

fn (h Holder[T]) get() T {
	return h.value
}

fn same[T](x T) T {
	return x
}

fn count_len[T](x T) int {
	return x.len
}

fn pair_str(a Shown, n int) string {
	return '${a.str()}:${n}'
}

fn joined(a string, b string) string {
	return '${a}:${b}'
}

fn main() {
	println(pair_str(same(Id(2)), count_len('abcd'.repeat(4))))
	println(pair_str(Holder[Id]{3}.get(), count_len('abcd'.repeat(4))))
	println(joined(same(Id(4)).str(), count_len('abcd'.repeat(4)).str()))
}
