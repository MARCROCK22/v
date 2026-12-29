type Id = int

struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) names2[U, W](_ U, _ W) string {
	return '${T.name},${U.name},${W.name}'
}

fn (h Holder[T]) next[U](value U) U {
	$if U is $int {
		return value + 1
	} $else {
		return value
	}
}

fn (h Holder[T]) get() T {
	return h.value
}

fn (h Holder[T]) same[U](value U) U {
	return value
}

fn (h Holder[T]) list[U](value U) []U {
	return [value]
}

fn name[U](_ U) string {
	return U.name
}

fn name_of_held[T](h Holder[T]) string {
	return name(h.get()) + ' ' + h.names(h.get())
}

fn test_the_type_of_an_alias_argument_is_inferred() {
	h := Holder[string]{'q'}
	assert h.names(Id(1)) == 'string,Id'
	assert h.names2(Id(1), 1.5) == 'string,Id,f64'
	assert h.names2(1.5, Id(1)) == 'string,f64,Id'
	assert int(h.next(Id(1))) == 2
}

fn test_the_receiver_has_an_alias_argument() {
	h := Holder[Id]{1}
	assert h.names('x') == 'Id,string'
	assert h.names(Id(1)) == 'Id,Id'
}

fn test_the_alias_is_an_explicit_argument() {
	h := Holder[string]{'q'}
	assert h.names[Id](Id(1)) == 'string,Id'
}

fn test_the_argument_is_a_generic_call() {
	h := Holder[Id]{1}
	g := Holder[string]{'q'}
	assert h.names(h.get()) == 'Id,Id'
	assert h.names(h.same(h.value)) == 'Id,Id'
	assert g.names(h.get()) == 'string,Id'
	assert g.names(g.same(Id(2))) == 'string,Id'
	assert g.names(h.list(Id(2))) == 'string,[]Id'
	assert g.names(g.get()) == 'string,string'
	assert name(h.get()) == 'Id'
	assert name(g.same(Id(2))) == 'Id'
	assert name(g.same(2)) == 'int'
	assert name_of_held(h) == 'Id Id,Id'
	assert name_of_held(g) == 'string string,string'
}
