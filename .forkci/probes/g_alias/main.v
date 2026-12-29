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

fn boxes() []IntBox {
	return [IntBox{
		value: 1
	}]
}

fn main() {
	b := boxes()
	println(b[0] in b)
}
