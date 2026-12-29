fn show[T](value T) string {
	return 'show ${value}'
}

struct Box[T] {
	value T
}

fn (a Box[T]) == (b Box[T]) bool {
	return show(a.value) == show(b.value)
}

fn (a Box[T]) < (b Box[T]) bool {
	return show(a.value) < show(b.value)
}

type IntBox = Box[int]

fn (a IntBox) + (b IntBox) IntBox {
	return IntBox{
		value: a.value + b.value
	}
}

fn main() {
	a := IntBox{
		value: 1
	}
	println((a + a).value)
}
