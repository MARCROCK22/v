module main

import lib

type Id = int
type Number = int
type Score = Number

struct Mine {
	id    Id
	other lib.Id
}

fn mine[U](_ U) string {
	return U.name
}

fn of_value[T](h lib.Holder[T], m Mine) string {
	return mine(h.value) + ' ' + mine(h.size) + ' ' + mine(h.id) + ' ' + mine(m.id) + ' ' + mine(m.other) + ' ' + h.names(m.id)
}

fn main() {
	h := lib.Holder[Id]{
		value: 1
	}
	s := lib.Holder[Score]{
		value: 1
	}
	o := lib.Holder[lib.Id]{
		value: 'x'
	}
	m := Mine{}
	println('1 ' + h.own())
	println('2 ' + s.own())
	println('3 ' + o.own())
	println('4 ' + h.of_fields())
	println('5 ' + s.of_fields())
	println('6 ' + lib.Holder[int]{}.of_fields())
	println('7 ' + h.names(h.value))
	println('8 ' + h.names(h.id))
	println('9 ' + o.names(h.value))
	println('10 ' + lib.name(h.value))
	println('11 ' + lib.name(o.value))
	println('12 ' + mine(s.all()[0]))
	println('13 ' + of_value(h, m))
	println('14 ' + of_value(s, m))
	println('15 ' + of_value(o, m))
	println('16 ' + h.names(if h.value == 1 { h.value } else { Id(2) }))
}
