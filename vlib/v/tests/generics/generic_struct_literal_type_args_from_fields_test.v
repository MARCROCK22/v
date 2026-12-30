// A literal of a generic struct written without its type arguments,
// `Box{ item: a }`, takes them from the types of its fields. In the body of a
// generic function they are the types of that instance: the check cannot tell
// them from `a A`, and the instance kept the bare `Box`, which the C compiler
// rejected on its first use.

struct Box[T] {
	item T
}

fn wrap[A](a A) string {
	inferred := Box{
		item: a
	}
	return '${inferred.item} ${typeof(inferred).name}'
}

fn from_local[A](a A) string {
	copy := a
	inferred := Box{
		item: copy
	}
	return '${inferred.item}'
}

fn test_a_generic_struct_literal_takes_its_type_arguments_from_its_fields_in_a_generic_body() {
	assert wrap(1) == '1 Box[int]'
	assert wrap('x') == 'x Box[string]'
	assert from_local(2.5) == '2.5'
}

fn test_a_generic_struct_literal_takes_its_type_arguments_from_its_fields_in_an_array_or_a_selector() {
	// Outside of a generic body the check inferred them for the literal, but the
	// array or the selector around it had asked for its type first: `[]Box` and
	// `Box`, which the C compiler rejected.
	boxes := [Box{
		item: 3
	}]
	assert '${boxes[0].item} ${typeof(boxes).name}' == '3 []Box[int]'
	assert Box{
		item: 2
	}.item == 2
}

fn (b Box[T]) with(x T) Box[T] {
	return Box[T]{
		item: x
	}
}

fn chained[A](a A, b A) string {
	made := Box{
		item: a
	}.with(b)
	return '${made.item} ${typeof(made).name}'
}

fn chained_with_the_name_of_the_struct_parameter[T](x T) Box[T] {
	return Box{
		item: x
	}.with(x)
}

fn chained_list[T](x T) int {
	return Box{
		item: [x]
	}.with([x, x]).item.len
}

fn test_a_method_can_be_called_on_a_generic_struct_literal_in_a_generic_body() {
	assert chained(1, 2) == '2 Box[int]'
	assert chained('x', 'y') == 'y Box[string]'
	assert chained_with_the_name_of_the_struct_parameter(2.5).item == 2.5
	assert chained_list('a') == 2
}
