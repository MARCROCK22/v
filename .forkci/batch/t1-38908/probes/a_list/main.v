type Id = int
type Meters = f64

struct Pair[A, B] {
	a A
	b B
}

struct List[T] {
	items []T
}

fn (l List[T]) conv[U](f fn (T) U) List[U] {
	return List[U]{
		items: l.items.map(f(it))
	}
}

fn (l List[T]) fold[U](init U, f fn (U, T) U) U {
	mut acc := init
	for x in l.items {
		acc = f(acc, x)
	}
	return acc
}

fn (l List[T]) zip[U](o List[U]) []Pair[T, U] {
	mut res := []Pair[T, U]{}
	for i, x in l.items {
		res << Pair[T, U]{x, o.items[i]}
	}
	return res
}

fn (l List[T]) kind[U](_ U) string {
	return '${T.name}/${U.name}'
}

fn kind_of[T](_ List[T]) string {
	return T.name
}

fn main() {
	l := List[Id]{
		items: [Id(1), Id(2)]
	}
	println(l.conv(fn (x Id) string {
		return 'n${x}'
	}).items)
	println(kind_of(l.conv(fn (x Id) Id {
		return x + 1
	})))
	println(kind_of(l.conv(fn (x Id) int {
		return int(x) * 2
	})))
	println(kind_of(l.conv(fn (x Id) Meters {
		return Meters(x) * 1.5
	})))
	println(l.conv(fn (x Id) Meters {
		return Meters(x) * 1.5
	}).fold(Meters(0), fn (a Meters, b Meters) Meters {
		return a + b
	}))
	println(l.fold(0, fn (a int, b Id) int {
		return a + int(b)
	}))
	println(l.fold(Id(0), fn (a Id, b Id) Id {
		return a + b
	}))
	println(l.fold('', fn (a string, b Id) string {
		return a + '${b};'
	}))
	println(l.zip(l.conv(fn (x Id) string {
		return 's${x}'
	})).map('${it.a}${it.b}'))
	println(l.kind(l.items[0]))
	println(l.kind(l.fold(Id(0), fn (a Id, b Id) Id {
		return a + b
	})))
	println(l.kind(l.conv(fn (x Id) Meters {
		return Meters(x)
	}).items[0]))
}
