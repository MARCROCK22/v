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

fn of_parameter[T](h Holder[T], m map[T]string) string {
	mut out := []string{}
	for key, _ in m {
		out << h.names(key)
		out << [1].map(h.names(key))[0]
		out << name(key)
		out << [1].map(name(key))[0]
	}
	return out.join(' ')
}

fn of_field[T](h Holder[T]) string {
	mut out := []string{}
	for key, _ in h.dict {
		out << h.names(key)
		out << [1].map(name(key))[0]
	}
	return out.join(' ')
}

fn of_result[T](h Holder[T]) string {
	mut out := []string{}
	for key, _ in h.table() {
		out << h.names(key)
		out << [1].map(name(key))[0]
	}
	return out.join(' ')
}

fn with_value[T](h Holder[T], m map[T]T) string {
	mut out := []string{}
	for key, value in m {
		out << name(key)
		out << name(value)
		out << [key].map(h.names(value))[0]
		out << [value].map(h.names(key))[0]
	}
	return out.join(' ')
}

fn of_keys[T](h Holder[T], m map[T]string) string {
	mut out := []string{}
	for key in m.keys() {
		out << h.names(key)
		out << [1].map(h.names(key))[0]
	}
	return out.join(' ')
}

fn copied[T](h Holder[T], m map[T]string) string {
	mut out := []string{}
	for key, _ in m {
		other := key
		out << h.names(other)
		out << [1].map(name(other))[0]
		out << name(same(key))
		out << [key].map(name(it))[0]
	}
	return out.join(' ')
}

fn in_a_closure[T](h Holder[T], m map[T]string) string {
	mut out := []string{}
	for key, _ in m {
		f := fn [key] [T] () string {
			return name(key)
		}
		out << f()
	}
	return out.join(' ')
}

fn nested[T](m map[T]string, lists map[string][]T) string {
	mut out := []string{}
	for key, _ in m {
		for other, _ in m {
			out << [other].map(name(key))[0]
			out << [key].map(name(other))[0]
		}
		for _, list in lists {
			out << list.map(name(key))[0]
		}
	}
	return out.join(' ')
}

fn one_after_the_other[T](m map[T]string) string {
	mut out := []string{}
	for key, _ in m {
		out << name(key)
	}
	for key, _ in {
		'a': 1
	} {
		out << name(key)
	}
	for key, _ in m {
		out << name(key)
	}
	for key, _ in [1.5] {
		out << name(key)
	}
	return out.join(' ')
}

fn (h Holder[T]) in_a_method() string {
	mut out := []string{}
	for key, _ in h.dict {
		out << h.names(key)
		out << [1].map(name(key))[0]
	}
	return out.join(' ')
}

fn main() {
	h_id := Holder[Id]{
		value: Id(1)
		dict:  {
			Id(1): 'a'
		}
	}
	m_id := {
		Id(1): 'a'
	}
	t_id := {
		Id(1): Id(1)
	}
	println(of_parameter(h_id, m_id))
	println(of_field(h_id))
	println(of_result(h_id))
	println(with_value(h_id, t_id))
	println(of_keys(h_id, m_id))
	println(copied(h_id, m_id))
	println(in_a_closure(h_id, m_id))
	println(nested(m_id, {
		'a': [Id(1)]
	}))
	println(one_after_the_other(m_id))
	println(h_id.in_a_method())
	h_score := Holder[Score]{
		value: Score(1)
		dict:  {
			Score(1): 'a'
		}
	}
	m_score := {
		Score(1): 'a'
	}
	t_score := {
		Score(1): Score(1)
	}
	println(of_parameter(h_score, m_score))
	println(of_field(h_score))
	println(of_result(h_score))
	println(with_value(h_score, t_score))
	println(of_keys(h_score, m_score))
	println(copied(h_score, m_score))
	println(in_a_closure(h_score, m_score))
	println(nested(m_score, {
		'a': [Score(1)]
	}))
	println(one_after_the_other(m_score))
	println(h_score.in_a_method())
	h_name := Holder[Name]{
		value: Name('a')
		dict:  {
			Name('a'): 'a'
		}
	}
	m_name := {
		Name('a'): 'a'
	}
	t_name := {
		Name('a'): Name('a')
	}
	println(of_parameter(h_name, m_name))
	println(of_field(h_name))
	println(of_result(h_name))
	println(with_value(h_name, t_name))
	println(of_keys(h_name, m_name))
	println(copied(h_name, m_name))
	println(in_a_closure(h_name, m_name))
	println(nested(m_name, {
		'a': [Name('a')]
	}))
	println(one_after_the_other(m_name))
	println(h_name.in_a_method())
	h_shade := Holder[Shade]{
		value: Shade(Color.red)
		dict:  {
			Shade(Color.red): 'a'
		}
	}
	m_shade := {
		Shade(Color.red): 'a'
	}
	t_shade := {
		Shade(Color.red): Shade(Color.red)
	}
	println(of_parameter(h_shade, m_shade))
	println(of_field(h_shade))
	println(of_result(h_shade))
	println(with_value(h_shade, t_shade))
	println(of_keys(h_shade, m_shade))
	println(copied(h_shade, m_shade))
	println(in_a_closure(h_shade, m_shade))
	println(nested(m_shade, {
		'a': [Shade(Color.red)]
	}))
	println(one_after_the_other(m_shade))
	println(h_shade.in_a_method())
	h_int := Holder[int]{
		value: 1
		dict:  {
			1: 'a'
		}
	}
	m_int := {
		1: 'a'
	}
	t_int := {
		1: 1
	}
	println(of_parameter(h_int, m_int))
	println(of_field(h_int))
	println(of_result(h_int))
	println(with_value(h_int, t_int))
	println(of_keys(h_int, m_int))
	println(copied(h_int, m_int))
	println(in_a_closure(h_int, m_int))
	println(nested(m_int, {
		'a': [1]
	}))
	println(one_after_the_other(m_int))
	println(h_int.in_a_method())
	h_string := Holder[string]{
		value: 'a'
		dict:  {
			'a': 'a'
		}
	}
	m_string := {
		'a': 'a'
	}
	t_string := {
		'a': 'a'
	}
	println(of_parameter(h_string, m_string))
	println(of_field(h_string))
	println(of_result(h_string))
	println(with_value(h_string, t_string))
	println(of_keys(h_string, m_string))
	println(copied(h_string, m_string))
	println(in_a_closure(h_string, m_string))
	println(nested(m_string, {
		'a': ['a']
	}))
	println(one_after_the_other(m_string))
	println(h_string.in_a_method())
}
