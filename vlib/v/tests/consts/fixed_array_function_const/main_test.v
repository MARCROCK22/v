import lookup

const local_table = make_local_table()

fn make_local_table() [3]string { return ['one', 'two', 'three']! }

fn test_fixed_array_function_constants() {
	assert lookup.get(0) == 11
	assert lookup.get(3) == 44
	assert lookup.table[2] == 33
	assert lookup.get_alias(0) == 55
	assert lookup.aliased[1] == 66
	assert local_table[1] == 'two'
}

fn test_fixed_array_function_constants_are_printed() {
	assert '${local_table}' == "['one', 'two', 'three']"
	assert local_table.str() == "['one', 'two', 'three']"
	assert '${lookup.table}' == '[11, 22, 33, 44]'
	assert '${lookup.aliased}'.contains('[55, 66]')
}

fn test_fixed_array_function_constants_are_used_as_values() {
	mut words := []string{}
	for word in local_table {
		words << word
	}
	assert words == ['one', 'two', 'three']
	copied := local_table
	assert copied == ['one', 'two', 'three']!
	assert local_table.len == 3
}
