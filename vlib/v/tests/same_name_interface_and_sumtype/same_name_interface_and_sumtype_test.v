module main

import pkg.iface_mod
import selecting_mod
import struct_mod { Any, Box, Choice, Items }
import sum_mod

struct Own {
	n int = 5
}

type Mixed = bool | string

struct Owner {
	value  Any    = Any{}
	choice Choice = Choice{}
}

struct GenericOwner[T] {
	item   T
	choice Choice = Choice{}
}

fn test_an_interface_keeps_its_own_module_when_another_module_has_a_sum_type_of_the_same_name() {
	holder := iface_mod.Holder{
		label: 'hi'
	}
	value := holder.get() or { panic('expected a value') }
	assert value is string
	assert sum_mod.describe(sum_mod.Any('hi')) == 'string'
	assert sum_mod.describe(sum_mod.Any(1)) == 'int'
}

fn new_any() Any {
	return Any{}
}

fn maybe_any() ?Any {
	return Any{}
}

fn any_n(value Any) int {
	return value.n
}

fn holds_int(choice Choice) bool {
	return choice is int
}

fn test_an_empty_literal_of_a_selected_struct_is_not_a_sum_type_of_the_same_name() {
	mut value := Any{}
	assert value.n == 7
	value = Any{
		n: 1
	}
	assert value.n == 1
	value = Any{}
	assert value == Any{}
	pointer := &Any{}
	assert pointer.n == 7
	assert [Any{}].map(it.n) == [7]
	assert []Any{len: 2, init: Any{}}[1].n == 7
	assert new_any().n == 7
	assert any_n(Any{}) == 7
	optional := maybe_any() or {
		Any{
			n: 2
		}
	}
	assert optional.n == 7
	assert Owner{}.value.n == 7
	assert selecting_mod.Holder{}.value.n == 7
	assert selecting_mod.GenericHolder[int]{}.value.n == 7
	assert []Any{len: 2}[1].n == 7
	assert $zero(Any).n == 7
}

fn test_an_empty_literal_of_a_selected_sum_type_keeps_its_own_first_variant() {
	assert Choice{} is int
	assert struct_mod.Choice{} is int
	assert sum_mod.Choice{} is string
	assert selecting_mod.new_mixed() is int
	mut choice := Choice('x')
	choice = Choice{}
	assert choice is int
	assert Owner{}.choice is int
	assert holds_int(GenericOwner[string]{}.choice)
}

fn test_an_empty_literal_of_a_selected_alias_or_generic_struct_is_not_a_sum_type() {
	items := Items{}
	assert items.len == 0
	assert []Items{len: 2}[1].len == 0
	assert Box[int]{}.size == 9
	assert Box[Any]{}.value.n == 7
}

fn test_an_empty_literal_of_a_main_type_is_not_a_sum_type_of_the_same_name() {
	assert Own{}.n == 5
	assert selecting_mod.zero[Own]().n == 5
	assert Mixed{} is bool
	assert selecting_mod.zero[Mixed]() is bool
	assert selecting_mod.zero[Any]().n == 7
	assert selecting_mod.zero[Choice]() is int
	assert selecting_mod.zero[sum_mod.Choice]() is string
}
