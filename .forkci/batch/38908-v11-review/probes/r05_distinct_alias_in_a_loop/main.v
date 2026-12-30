type Id = distinct int

struct Holder[T] {
	value T
}

fn (h Holder[T]) all() []T {
	return [h.value]
}

fn total[T](h Holder[T]) int {
	mut sum := 0
	for x in h.all() {
		sum += x
	}
	return sum
}

fn main() {
	println(total(Holder[Id]{3}))
}
