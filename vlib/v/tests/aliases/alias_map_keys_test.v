type Foo = map[string]string

fn test_alias_map_keys() {
	keys_list := Foo({
		'foo1': 'bar1'
		'foo2': 'bar2'
		'foo3': 'bar3'
	}).keys()

	println(keys_list)
	assert keys_list == ['foo1', 'foo2', 'foo3']
}

type Counts = map[string]int

// `keys()` and `values()` have the types of the map inside an expression too.
fn first_key_marked(counts Counts) string {
	return counts.keys()[0] + '!'
}

fn last_value_plus_one(counts Counts) int {
	return counts.values().last() + 1
}

fn test_alias_map_keys_and_values_in_expressions() {
	counts := Counts({
		'a': 1
		'b': 2
	})
	assert first_key_marked(counts) == 'a!'
	assert last_value_plus_one(counts) == 3
}
