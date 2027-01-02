import idlist

// `main` and `idlist` both declare an alias `Id` with a `str` method, of different types.
// The text of a container must use the method of the alias that its elements have.
type Id = string

fn (i Id) str() string {
	return 'main(${string(i)})'
}

struct Item {
	n int
}

fn (i Item) str() string {
	return 'main item ${i.n}'
}

struct Plain {
	s string
}

fn (p Plain) str() string {
	return 'main plain ${p.s}'
}

type Count = int

fn (c Count) str() string {
	return 'main count ${int(c)}'
}

struct Embedding {
	s string
}

fn (e Embedding) str() string {
	return 'main embedding ${e.s}'
}

type Any = bool | f64

fn (a Any) str() string {
	return 'main any'
}

fn list() []Id {
	return [Id('a')]
}

fn test_text_made_inside_the_module() {
	expected := ['[idlist(1)]', '[idlist(1)]', "{'k': idlist(2)}", "{'k': idlist(2)}"]
	assert idlist.texts_of_calls() == expected
	assert idlist.texts_of_variables() == expected
}

fn test_printed_call_of_main() {
	assert '${idlist.public_list()}' == '[idlist(1)]'
	assert '${list()}' == "['main(a)']"
	assert list().str() == "['main(a)']"
}

fn test_printed_field_of_a_struct_of_the_module() {
	box := idlist.box()
	assert '${box.list}' == '[idlist(1)]'
	assert '${box.by_name}' == "{'k': idlist(2)}"
	assert box.by_name.str() == "{'k': idlist(2)}"
	assert '${box.pair}' == '[idlist(3), idlist(4)]'
	assert box.pair.str() == '[idlist(3), idlist(4)]'
}

fn test_printed_map_of_structs_of_the_module() {
	items := idlist.items()
	assert '${items}' == "{'k': idlist item 5}"
	assert items.str() == "{'k': idlist item 5}"
	assert '${Item{6}}' == 'main item 6'
}

fn test_printed_struct_without_str_method() {
	expected := 'idlist.Plain{\n    n: 6\n}'
	plain := idlist.plain()
	assert '${plain}' == expected
	assert '${[plain]}' == '[${expected}]'
	items := idlist.plain_items()
	assert '${items}' == "{'k': ${expected}}"
	assert items.str() == "{'k': ${expected}}"
	assert '${Plain{'x'}}' == 'main plain x'
}

fn without_twin(text string) string {
	return text.replace('Twin', '')
}

fn test_printed_struct_with_the_name_of_an_alias_of_main() {
	expected := without_twin('${idlist.twin_count()}')
	count := idlist.count()
	assert '${count}' == expected
	assert count.str() == expected
	assert idlist.count().str() == expected
	assert '${[count]}' == '[${expected}]'
	assert '${Count(4)}' == 'main count 4'
}

fn test_printed_struct_with_an_embedded_struct() {
	expected := without_twin('${idlist.twin_embedding()}')
	embedding := idlist.embedding()
	assert '${embedding}' == expected
	assert embedding.str() == expected
	assert '${[embedding]}' == '[${expected}]'
	assert '${Embedding{'x'}}' == 'main embedding x'
}

fn test_printed_fields_with_the_names_of_types_of_main() {
	expected := without_twin('${idlist.twin_holder()}')
	assert expected.contains('\n        n: 7\n    }')
	assert '${idlist.holder()}' == expected
	assert '${Any(true)}' == 'main any'
}
