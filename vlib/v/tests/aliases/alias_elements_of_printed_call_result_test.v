// The text of a container uses the `str` method of the alias of its elements, also when the
// container is the result of a call and no variable holds it.
import os
import time

type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

type Key = Id

type Ids = []Id

type Plain = int

type Value = string | []Id

struct Holder[T] {
	value T
}

fn (h Holder[T]) all() []T {
	return [h.value]
}

struct Box {
	ids  []Id
	by   map[string]Id
	pair [2]Id
}

struct Maker {
	make fn () []Id = ids
}

fn (b Box) items() []Id {
	return b.ids
}

fn ids() []Id {
	return [Id(1), Id(2)]
}

fn rows() [][]Id {
	return [[Id(1)], [Id(2)]]
}

fn pair() [2]Id {
	return [Id(1), Id(2)]!
}

fn aliased_rows() []Ids {
	return [Ids([Id(1)]), Ids([Id(2)])]
}

fn keys() []Key {
	return [Key(Id(1))]
}

fn plain_list() []Plain {
	return [Plain(1)]
}

fn plain_by_name() map[string]Plain {
	return {
		'k': Plain(1)
	}
}

fn tag_list() []Tag {
	return [Tag('t')]
}

fn waits() []time.Duration {
	return [time.second, 2 * time.millisecond]
}

fn by_name() map[string]Id {
	return {
		'k': Id(3)
	}
}

fn lists_by_name() map[string][]Id {
	return {
		'k': [Id(3)]
	}
}

fn by_id() map[Id]string {
	return {
		Id(4): 'v'
	}
}

fn tags() map[string]Tag {
	return {
		'k': Tag('t')
	}
}

fn by_tag() map[Tag]int {
	return {
		Tag('t'): 1
	}
}

fn maybe(ok bool) ?[]Id {
	if !ok { return none }
	return [Id(5)]
}

fn result() ![]Id {
	return [Id(6)]
}

fn list_of[T](x T) []T {
	return [x, x]
}

fn map_of[T](x T) map[string]T {
	return {
		'k': x
	}
}

fn option_of[T](x T) ?[]T {
	return [x]
}

fn test_interpolated_call() {
	assert '${ids()}' == '[Id(1), Id(2)]'
	assert '${rows()}' == '[[Id(1)], [Id(2)]]'
	assert '${pair()}' == '[Id(1), Id(2)]'
	assert '${maybe(true)}' == 'Option([Id(5)])'
	assert '${maybe(false)}' == 'Option(none)'
	assert '${maybe(true) or { [] }}' == '[Id(5)]'
	assert '${result()!}' == '[Id(6)]'
	assert '${Box{ ids: ids() }.items()}' == '[Id(1), Id(2)]'
}

fn test_str_method_of_call() {
	assert ids().str() == '[Id(1), Id(2)]'
	assert rows().str() == '[[Id(1)], [Id(2)]]'
	assert pair().str() == '[Id(1), Id(2)]'
	assert by_name().str() == "{'k': Id(3)}"
	assert list_of(Id(7)).str() == '[Id(7), Id(7)]'
	assert tag_list().str() == "['#t']"
	assert list_of(Tag('t')).str() == "['#t', '#t']"
	assert (if ids().len > 0 { ids() } else { []Id{} }).str() == '[Id(1), Id(2)]'
}

fn test_generic_call() {
	assert '${list_of(Id(7))}' == '[Id(7), Id(7)]'
	assert '${list_of[Id](7)}' == '[Id(7), Id(7)]'
	assert '${option_of(Id(7))}' == 'Option([Id(7)])'
	assert '${map_of(Id(7))}' == "{'k': Id(7)}"
	assert '${Holder[Id]{7}.all()}' == '[Id(7)]'
	assert '${list_of(7)}' == '[7, 7]'
}

fn test_variable_of_generic_call() {
	list := list_of(Id(7))
	assert '${list}' == '[Id(7), Id(7)]'
	assert list.str() == '[Id(7), Id(7)]'
	unwrapped := option_of(Id(7)) or { [] }
	assert '${unwrapped}' == '[Id(7)]'
}

fn both_texts[T](x T) string {
	list := list_of(x)
	return '${list_of(x)} ${list} ${list_of(x).str()}'
}

fn derived_texts[T](x T) string {
	mapped := map_of(x)
	mut text := '${list_of(x).reverse()} ${mapped.values()}'
	text += ' ${if mapped.len > 0 { list_of(x) } else { []T{} }}'
	if found := option_of(x) {
		text += ' ${found}'
	}
	return text
}

fn test_call_in_generic_function() {
	assert both_texts(7) == '[7, 7] [7, 7] [7, 7]'
	assert both_texts(Id(7)) == '[Id(7), Id(7)] [Id(7), Id(7)] [Id(7), Id(7)]'
	assert both_texts(Tag('t')) == "['#t', '#t'] ['#t', '#t'] ['#t', '#t']"
	assert derived_texts(7) == '[7, 7] [7] [7, 7] [7]'
	assert derived_texts(Id(7)) == '[Id(7), Id(7)] [Id(7)] [Id(7), Id(7)] [Id(7)]'
}

fn test_map_with_alias() {
	assert '${by_name()}' == "{'k': Id(3)}"
	assert '${lists_by_name()}' == "{'k': [Id(3)]}"
	assert '${by_id()}' == "{Id(4): 'v'}"
	assert '${tags()}' == "{'k': '#t'}"
	assert '${by_tag()}' == "{'#t': 1}"
	m := by_name()
	assert '${m}' == "{'k': Id(3)}"
	assert m.str() == "{'k': Id(3)}"
	assert '${m.values()}' == '[Id(3)]'
	assert '${by_id().keys()}' == '[Id(4)]'
}

fn test_array_method_of_call() {
	assert ids().map(it.str()) == ['Id(1)', 'Id(2)']
	assert list_of(Id(7)).map(it.str()) == ['Id(7)', 'Id(7)']
	assert '${ids().filter(it == 1)}' == '[Id(1)]'
	assert '${list_of(Id(7)).filter(it == 7)}' == '[Id(7), Id(7)]'
	assert '${ids().reverse()}' == '[Id(2), Id(1)]'
	assert '${ids().clone()}' == '[Id(1), Id(2)]'
	assert '${ids()[..1]}' == '[Id(1)]'
}

fn test_variable() {
	fixed := pair()
	assert '${fixed}' == '[Id(1), Id(2)]'
	assert fixed.str() == '[Id(1), Id(2)]'
	texts := tag_list()
	assert '${texts}' == "['#t']"
	assert texts.str() == "['#t']"
	assert '${tag_list()}' == "['#t']"
	for _, list in lists_by_name() {
		assert '${list}' == '[Id(3)]'
	}
	for i, row in aliased_rows() {
		assert '${row}' == 'Ids([Id(${i + 1})])'
	}
	captured := ids()
	captured_map := by_name()
	text := fn [captured, captured_map] () string {
		return '${captured} ${captured.str()} ${captured_map} ${captured_map.str()}'
	}
	assert text() == "[Id(1), Id(2)] [Id(1), Id(2)] {'k': Id(3)} {'k': Id(3)}"
}

fn change(mut list []Id, mut names []Tag) string {
	list << Id(3)
	names << Tag('u')
	// The text of a `mut` parameter can start with `&`.
	return '${list} ${list.str().trim_left('&')} ${names} ${names.str().trim_left('&')}'
}

fn test_captured_mut_variable() {
	mut list := ids()
	add := fn [mut list] () string {
		list << Id(3)
		// The text of a reference starts with `&`.
		return '${list} ${list.str().trim_left('&')}'
	}
	assert add() == '[Id(1), Id(2), Id(3)] [Id(1), Id(2), Id(3)]'
}

fn test_mut_parameter() {
	mut list := ids()
	mut names := tag_list()
	text := change(mut list, mut names)
	assert text == "[Id(1), Id(2), Id(3)] [Id(1), Id(2), Id(3)] ['#t', '#u'] ['#t', '#u']"
}

fn test_value_of_a_branch() {
	assert '${if ids().len > 0 { ids() } else { []Id{} }}' == '[Id(1), Id(2)]'
	list := if ids().len > 0 { ids() } else { []Id{} }
	assert '${list}' == '[Id(1), Id(2)]'
	if found := maybe(true) {
		assert '${found}' == '[Id(5)]'
	}
}

fn test_function_value_call() {
	make := ids
	assert '${make()}' == '[Id(1), Id(2)]'
	maker := Maker{}
	assert '${maker.make()}' == '[Id(1), Id(2)]'
}

fn test_struct_field() {
	box := Box{
		ids:  ids()
		by:   by_name()
		pair: pair()
	}
	assert '${box.ids}' == '[Id(1), Id(2)]'
	assert '${box.by}' == "{'k': Id(3)}"
	assert '${box.pair}' == '[Id(1), Id(2)]'
	assert box.by.str() == "{'k': Id(3)}"
	assert box.pair.str() == '[Id(1), Id(2)]'
}

fn narrowed_texts(value Value) string {
	text := match value {
		[]Id { '${value}' }
		else { '' }
	}
	if value is []Id {
		return '${text} ${value} ${value.str()}'
	}
	return text
}

fn test_sum_type_variant() {
	value := Value(ids())
	assert narrowed_texts(value) == '[Id(1), Id(2)] [Id(1), Id(2)] [Id(1), Id(2)]'
	assert '${value}'.contains('[Id(1), Id(2)]')
}

fn test_alias_of_alias() {
	assert '${keys()}' == '[Id(1)]'
	assert '${Ids(ids())}' == 'Ids([Id(1), Id(2)])'
	assert '${aliased_rows()}' == '[Ids([Id(1)]), Ids([Id(2)])]'
	assert aliased_rows().str() == '[Ids([Id(1)]), Ids([Id(2)])]'
	rows := aliased_rows()
	assert '${rows}' == '[Ids([Id(1)]), Ids([Id(2)])]'
}

fn test_alias_of_another_module() {
	expected := '[1.000s, 2.000ms]'
	assert '${waits()}' == expected
	assert waits().str() == expected
	list := waits()
	assert '${list}' == expected
}

fn test_alias_without_str_method() {
	assert '${plain_list()}' == '[1]'
	assert plain_list().str() == '[1]'
	assert '${plain_by_name()}' == "{'k': 1}"
	m := plain_by_name()
	assert '${m}' == "{'k': 1}"
}

fn test_println_and_dump() {
	mut capture := os.stdio_capture() or { panic(err) }
	println(ids())
	println(maybe(true) or { [] })
	println(by_name())
	println(if ids().len > 0 { ids() } else { []Id{} })
	dump(ids())
	list := ids()
	dump(list)
	dump(aliased_rows())
	out, err := capture.finish()
	assert out.join('') == "[Id(1), Id(2)]\n[Id(5)]\n{'k': Id(3)}\n[Id(1), Id(2)]\n"
	assert err.join('').count(': [Id(1), Id(2)]') == 2
	assert err.join('').contains('aliased_rows(): [Ids([Id(1)]), Ids([Id(2)])]')
}
