type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn (i Id) twice() int {
	return int(i) * 2
}

fn (a Id) + (b Id) Id {
	return Id(int(a) + int(b) + 100)
}

type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

type Ids = []int

fn (i Ids) str() string {
	return 'Ids ${i.len}'
}

type Plain = int
type Val = string | Id

interface Shown {
	str() string
}

struct Holder[T] {
	value T
}

fn (h Holder[T]) get() T {
	return h.value
}

fn (h Holder[T]) with[U](x U) U {
	return x
}

fn same[T](x T) T {
	return x
}

fn pick[T, U](x T, y U) U {
	return y
}

fn list[T](x T) []T {
	return [x, x]
}

fn maybe[T](x T) ?T {
	return x
}

fn text(value Shown) string {
	return value.str()
}

fn kind(v Val) string {
	return match v {
		string { 'string' }
		Id { 'Id' }
	}
}

fn joined(a string, b string) string {
	return a + ' ' + b
}

fn main() {
	for i in 0 .. 3 {
		a := same('x${i}'.repeat(2))
		println(a)
		println(same('y${i}'.repeat(2)))
		println(same(Tag('z${i}'.repeat(2))))
		println(list('w${i}'))
		println(same(Ids([i, i])))
	}
}
