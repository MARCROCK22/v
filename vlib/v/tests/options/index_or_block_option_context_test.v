struct Integration {
	id int
}

fn accepts_option(value ?Integration) bool {
	return value == none
}

fn test_array_index_or_none_assigned_to_option() {
	integrations := []Integration{}
	mut current := ?Integration{}
	current = integrations[0] or { none }
	assert current == none
}

fn test_array_index_or_option_literal_assigned_to_option() {
	integrations := []Integration{}
	mut current := ?Integration{}
	current = integrations[0] or { ?Integration{} }
	assert current == none
}

fn test_chained_array_index_or_none_assigned_to_option() {
	integrations := [Integration{
		id: 1
	}, Integration{
		id: 2
	}]
	mut current := ?Integration{}
	current = integrations.filter(it.id == 1)[0] or { none }
	if value := current {
		assert value.id == 1
	} else {
		assert false
	}
}

fn test_chained_array_index_or_option_literal_assigned_to_option() {
	integrations := [Integration{
		id: 1
	}, Integration{
		id: 2
	}]
	mut current := ?Integration{}
	current = integrations.filter(it.id == 3)[0] or { ?Integration{} }
	assert current == none
}

fn test_array_index_or_none_keeps_present_value() {
	integrations := [Integration{
		id: 7
	}]
	mut current := ?Integration{}
	current = integrations[0] or { none }
	if value := current {
		assert value.id == 7
	} else {
		assert false
	}
}

fn test_map_index_or_none_assigned_to_option() {
	integrations := map[string]Integration{}
	mut current := ?Integration{}
	current = integrations['missing'] or { none }
	assert current == none
}

fn test_index_or_none_in_option_cast() {
	integrations := []Integration{}
	current := ?Integration(integrations[0] or { none })
	assert current == none
}

fn test_index_or_none_in_option_argument() {
	integrations := []Integration{}
	assert accepts_option(integrations[0] or { none })
}

fn same[T](x T) T {
	return x
}

fn listed[T](x T) []T {
	return [x]
}

fn last_or[T](list []T, other T) T {
	return same(list)[9] or { other }
}

fn test_or_block_of_an_index_on_the_result_of_a_generic_call() {
	names := ['a', 'b']
	missing := same(names)[7] or { 'none' }
	assert missing == 'none'
	present := same(names)[1] or { 'none' }
	assert present == 'b'
	assert listed(3)[4] or { -1 } == -1
	if name := same(names)[7] {
		assert false, name
	}
	if name := same(names)[0] {
		assert name == 'a'
	} else {
		assert false
	}
	index := 5
	fixed := same([1, 2, 3]!)[index] or { 0 }
	assert fixed == 0
	letter := same('abc')[index] or { `x` }
	assert letter == `x`
	assert last_or([1, 2], 8) == 8
}
