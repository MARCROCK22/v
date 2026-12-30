type Id = int
type Number = int
type Score = Number
type Numbers = []int
type Ids = []Id
type Table = map[string]Id

struct Box[T] {
	item T
}

type IntBox = Box[int]
type IdBox = Box[Id]
type IdBox2 = IdBox

struct Holder[T] {
	value T
}

fn (h Holder[T]) get() T {
	return h.value
}

fn (h Holder[T]) all() []T {
	return [h.value]
}

fn (h Holder[T]) opt() ?T {
	return h.value
}

fn (h Holder[T]) res() !T {
	return h.value
}

fn (h &Holder[T]) ref() &T {
	return &h.value
}

fn (h Holder[T]) dict() map[string]T {
	mut m := map[string]T{}
	m['a'] = h.value
	return m
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn name[U](_ U) string {
	return U.name
}

struct Plain {
	Holder[string]
}

struct Other {}

type Any = Other | Plain

struct Keeper {
mut:
	a Any
}

fn opt() ?Plain {
	return Plain{}
}

fn main() {
	a := Any(Plain{})
	mut m := Any(Plain{})
	k := Keeper{
		a: Plain{}
	}
	if a is Plain {
		println('1 ' + a.names[int](1))
	}
	if a is Plain {
		println('2 ' + a.names(1))
	}
	match a {
		Plain { println('3 ' + a.names[int](1)) }
		else {}
	}
	println('4 ' + (a as Plain).names[int](1))
	b := a as Plain
	println('5 ' + b.names[int](1))
	if x := opt() {
		println('6 ' + x.names[int](1))
	}
	if k.a is Plain {
		println('7 ' + k.a.names[int](1))
	}
	if mut m is Plain {
		println('8 ' + m.names[int](1))
	}
	if a is Plain {
		println('9 ' + a.Holder.names[int](1))
	}
	if a is Plain {
		c := a
		println('10 ' + c.names[int](1))
	}
	if a is Plain {
		println('11 ' + a.names[int](1) + a.names(1))
	}
}
