type Id = int
type Number = int
type Score = Number
type Name = string

fn (i Id) str() string {
	return 'id'
}

fn (n Name) str() string {
	return 'name'
}

enum Color {
	red
	green
}

type Shade = Color

struct Holder[T] {
	value T
	dict  map[T]string
}

fn (h Holder[T]) table() map[T]string {
	return h.dict
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn name[U](_ U) string {
	return U.name
}

fn same[U](u U) U {
	return u
}

fn change[T](mut m map[T]T, other T) string {
	mut out := []string{}
	for key, mut value in m {
		out << name(key)
		out << [1].map(name(key))[0]
		value = other
	}
	for key, value in m {
		out << '${key}'
		out << '${value}'
	}
	return out.join(' ')
}

fn kind[T](m map[T]string) string {
	mut out := []string{}
	for key, _ in m {
		out << typeof(key).name
		out << $if T is Id {
			'Id'
		} $else {
			'other'
		}
	}
	return out.join(' ')
}

fn break_and_continue[T](m map[T]string) string {
	mut out := []string{}
	outer: for key, _ in m {
		for other, _ in m {
			if name(key) == name(other) {
				continue outer
			}
			out << 'different'
		}
		out << 'never'
	}
	return '${out}'
}

fn main() {
	mut ids := {
		Id(1): Id(2)
	}
	println(change(mut ids, Id(3)))
	mut names := {
		Name('a'): Name('b')
	}
	println(change(mut names, Name('c')))
	mut numbers := {
		1: 2
	}
	println(change(mut numbers, 3))
	println(kind({
		Id(1): 'a'
	}))
	println(kind({
		'a': 'a'
	}))
	println(break_and_continue({
		Id(1): 'a'
	}))
	println(break_and_continue({
		1: 'a'
	}))
}
