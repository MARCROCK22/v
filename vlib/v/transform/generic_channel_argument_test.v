module transform

import v.flat
import v.types

fn test_channel_generic_arguments_use_the_element_type() {
	mut a := flat.FlatAst.new()
	mut tc := types.TypeChecker.new(&a)
	mut t := new_transformer(mut a, &tc, map[string]bool{})

	for name in ['chan int', 'chan []int', 'chan [2]int', 'chan chan []int', 'chan map[string][]int'] {
		assert !t.generic_arg_is_unresolved(flat.source_type_id(name)), name
		assert t.explicit_generic_arg_is_known_type(name, 'main'), name
	}

	for name in ['chan T', 'chan []T', 'chan [2]T', 'chan chan []T', 'chan map[string]T'] {
		assert t.generic_arg_is_unresolved(flat.source_type_id(name)), name
		assert !t.explicit_generic_arg_is_known_type(name, 'main'), name
	}

	assert !t.explicit_generic_arg_is_known_type('chan MissingType', 'main')
}

fn test_thread_types_are_resolved_by_the_type_of_their_value() {
	mut a := flat.FlatAst.new()
	mut tc := types.TypeChecker.new(&a)
	mut t := new_transformer(mut a, &tc, map[string]bool{})

	for name in ['thread', 'thread int', 'thread []int', 'thread [2]int', 'thread [][]string',
		'thread map[string]int', 'thread ?[]int', 'thread ![]int', 'thread (int, []int)',
		'thread fn () []int', 'thread !', 'thread ?', 'thread !void', 'thread void', '[]thread []int'] {
		assert !t.generic_arg_is_unresolved(flat.source_type_id(name)), name
	}

	for name in ['thread T', 'thread []T', 'thread [2]T', 'thread map[string]T', 'thread ?[]T',
		'thread !T', 'thread (int, T)', 'thread fn () T', '[]thread []T'] {
		assert t.generic_arg_is_unresolved(flat.source_type_id(name)), name
	}
}

fn test_thread_generic_arguments_use_the_result_type() {
	mut a := flat.FlatAst.new()
	mut tc := types.TypeChecker.new(&a)
	mut t := new_transformer(mut a, &tc, map[string]bool{})

	for name in ['thread', 'thread !', 'thread ?', 'thread int', 'thread ?int', 'thread []int',
		'thread map[string][]int', '[]thread !'] {
		assert !t.generic_arg_is_unresolved(flat.source_type_id(name)), name
	}

	for name in ['thread T', 'thread !T', 'thread []T', 'thread ?[]T', 'thread map[string]T',
		'[]thread T'] {
		assert t.generic_arg_is_unresolved(flat.source_type_id(name)), name
	}
}
