type Id = int
type Value = int | string

struct Holder[T] {
	value T
}

fn (h Holder[T]) all() []T {
	return [h.value]
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn name[U](_ U) string {
	return U.name
}

fn takes_int(x int) int {
	return x * 2
}

fn text(v Value) string {
	return match v {
		int { 'int ${v}' }
		string { 'string ${v}' }
	}
}

fn as_ints[T](h Holder[T]) {
	mut sum := 0
	mut list := []int{}
	table := {
		3: 'three'
	}
	for x in h.all() {
		sum += x
		list << x
		println(takes_int(x))
		println(table[x])
		println(x in [1, 3])
		println(x + 1)
		println(text(x))
		println(text(Value(x)))
	}
	xs := h.all().clone()
	y := xs[0]
	sum += y
	list << y
	println('${sum} ${list}')
	mut ys := []T{}
	ys << xs
	ys = xs[0..1].clone()
	println(ys.len)
}

fn main() {
	as_ints(Holder[Id]{3})
}
