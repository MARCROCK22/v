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
