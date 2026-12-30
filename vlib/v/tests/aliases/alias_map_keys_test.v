import alias_same_name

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

type Ages = map[string]int

// `alias_same_name.Ages` has its own `keys()`, which returns an `int`.
fn first_key_of_same_name(ages Ages) string {
	return ages.keys()[0] + '!'
}

fn test_alias_map_keys_with_the_name_of_an_alias_in_another_module() {
	assert first_key_of_same_name(Ages({
		'a': 1
	})) == 'a!'
	assert alias_same_name.make_ages().keys() + 1 == 2
}
