module alias_same_name

// used by alias_array_built_in_methods_test.v and alias_map_keys_test.v: their aliases have
// these names too, but not these methods.

pub type Ints = []string

pub fn (items Ints) last() string {
	return 'last of ${items.len}'
}

pub fn make_ints() Ints {
	return Ints(['a', 'b'])
}

pub type Ages = map[string]string

pub fn (ages Ages) keys() int {
	return ages.len
}

pub fn make_ages() Ages {
	return Ages({
		'a': 'b'
	})
}
