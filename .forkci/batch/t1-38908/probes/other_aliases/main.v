type Text = string
type Ids = []int

struct P {
	n int
}

type Q = P

fn name[T](_ T) string {
	return T.name
}

fn list[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

fn main() {
	println(name(list(Text('a'))))
	println(name(list(Q{1})))
	println(name(same(Ids([1]))))
	println(name(list(Ids([1]))))
	println(name(list(P{1})))
	println(name(list(1)))
}
