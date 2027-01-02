type Id = int

struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) names2[U, W](_ U, _ W) string {
	return '${T.name},${U.name},${W.name}'
}

fn (h Holder[T]) next[U](value U) U {
	$if U is $int {
		return value + 1
	} $else {
		return value
	}
}

fn (h Holder[T]) get() T {
	return h.value
}

fn (h Holder[T]) same[U](value U) U {
	return value
}

fn (h Holder[T]) list[U](value U) []U {
	return [value]
}

fn (h Holder[T]) maybe[U](value U) ?U {
	return value
}

fn (h Holder[T]) all() []T {
	return [h.value]
}

// order is the descending order for the values of the type of the holder.
fn (h Holder[T]) order[U](value U) int {
	return if U.name == T.name { -int(value) } else { int(value) }
}

fn order_in[T, U](h Holder[T], value U) int {
	return h.order(value)
}

fn (h Holder[T]) option() ?T {
	return h.value
}

fn (h Holder[T]) by_name() map[string]T {
	mut values := map[string]T{}
	values['a'] = h.value
	return values
}

fn (h &Holder[T]) ref() &T {
	return &h.value
}

struct Two[A, B] {
	a A
	b B
}

fn (t Two[A, B]) three[C](_ C) string {
	return '${A.name},${B.name},${C.name}'
}

fn (t Two[A, B]) four[C, D](_ C, _ D) string {
	return '${A.name},${B.name},${C.name},${D.name}'
}

fn hold[U](value U) Holder[U] {
	return Holder[U]{value}
}

fn name[U](_ U) string {
	return U.name
}

fn name_of_all[U](values ...U) string {
	return '${U.name} ${values.len}'
}

fn name_of_held[T](h Holder[T]) string {
	return name(h.get()) + ' ' + h.names(h.get())
}

fn test_the_type_of_an_alias_argument_is_inferred() {
	h := Holder[string]{'q'}
	assert h.names(Id(1)) == 'string,Id'
	assert h.names2(Id(1), 1.5) == 'string,Id,f64'
	assert h.names2(1.5, Id(1)) == 'string,f64,Id'
	assert int(h.next(Id(1))) == 2
}

fn test_the_receiver_has_an_alias_argument() {
	h := Holder[Id]{1}
	assert h.names('x') == 'Id,string'
	assert h.names(Id(1)) == 'Id,Id'
}

fn test_the_alias_is_an_explicit_argument() {
	h := Holder[string]{'q'}
	assert h.names[Id](Id(1)) == 'string,Id'
}

fn test_the_argument_is_a_generic_call() {
	h := Holder[Id]{1}
	g := Holder[string]{'q'}
	assert h.names(h.get()) == 'Id,Id'
	assert h.names(h.same(h.value)) == 'Id,Id'
	assert g.names(h.get()) == 'string,Id'
	assert g.names(g.same(Id(2))) == 'string,Id'
	assert g.names(h.list(Id(2))) == 'string,[]Id'
	assert g.names(g.get()) == 'string,string'
	assert name(h.get()) == 'Id'
	assert name(g.same(Id(2))) == 'Id'
	assert name(g.same(2)) == 'int'
	assert name_of_held(h) == 'Id Id,Id'
	assert name_of_held(g) == 'string string,string'
}

fn test_only_the_receiver_or_only_the_argument_has_an_alias() {
	h := Holder[Id]{1}
	assert h.names(h.maybe(h.value) or { Id(2) }) == 'Id,Id'
	assert hold(h.get()).names('x') == 'Id,string'
	t := Two[string, Id]{'a', 2}
	assert t.three(1.5) == 'string,Id,f64'
	assert t.three(t.b) == 'string,Id,Id'
	assert t.four(t.a, t.b) == 'string,Id,string,Id'
	assert t.four(t.b, t.a) == 'string,Id,Id,string'
}

type Number = int
type Score = Number
type Ratio = f64

fn test_the_alias_is_the_one_of_an_alias() {
	h := Holder[Score]{1}
	assert h.names(h.value) == 'Score,Score'
	assert h.names(h.get()) == 'Score,Score'
	assert name(h.get()) == 'Score'
	x := h.value
	assert h.names(x) == 'Score,Score'
	assert h.names(h.all()[0]) == 'Score,Score'
	assert h.names(h.option() or { Score(2) }) == 'Score,Score'
	assert Holder[string]{'q'}.names(h.value) == 'string,Score'
	assert name(h.value) == 'Score'
	assert name(Number(1)) == 'Number'
	t := Two[string, Score]{'a', 2}
	assert t.three(t.b) == 'string,Score,Score'
	assert t.four(t.b, t.a) == 'string,Score,Score,string'
}

fn test_the_argument_is_a_branch() {
	h := Holder[Id]{1}
	s := Holder[Score]{1}
	g := Holder[string]{'q'}
	for first in [true, false] {
		of_if := h.names(if first { h.value } else { Id(2) })
		assert of_if == 'Id,Id'
		of_match := h.names(match first {
			true { h.get() }
			else { h.value }
		})
		assert of_match == 'Id,Id'
		of_other := g.names(if first { h.get() } else { h.value })
		assert of_other == 'string,Id'
		of_function := name(if first { h.value } else { Id(2) })
		assert of_function == 'Id'
		of_alias := s.names(if first { s.value } else { Score(2) })
		assert of_alias == 'Score,Score'
		of_plain := h.names(if first { 1 } else { 2 })
		assert of_plain == 'Id,int'
	}
}

fn names_in_generic_code[T](h Holder[T], values []T) string {
	mut names := [h.names(h.value), h.names(h.get())]
	names << h.names(values[0])
	names << h.names(values.map(it)[0])
	names << name(h.value)
	names << name(values[0])
	return names.join(' ')
}

fn name_of_branch[T](h Holder[T], first bool) string {
	return h.names(if first { h.value } else { h.get() })
}

fn name_of_option[T](h Holder[T]) string {
	return name(h.option() or { h.value })
}

fn name_of_ref[T](h Holder[T]) string {
	r := h.ref()
	return name(*r)
}

fn names_of_elements[T](h Holder[T]) string {
	return h.all().map(h.names(it)).join(' ')
}

fn count_of_elements[T](h Holder[T], alias string) int {
	return h.all().filter(name(it) == alias).len
}

fn test_the_argument_has_an_alias_in_generic_code() {
	of_id := names_in_generic_code(Holder[Id]{1}, [Id(2)])
	assert of_id == 'Id,Id Id,Id Id,Id Id,Id Id Id'
	of_score := names_in_generic_code(Holder[Score]{1}, [Score(2)])
	assert of_score == 'Score,Score Score,Score Score,Score Score,Score Score Score'
	of_int := names_in_generic_code(Holder[int]{1}, [2])
	assert of_int == 'int,int int,int int,int int,int int int'
}

fn test_the_argument_is_a_value_that_an_expression_passes_on_in_generic_code() {
	h := Holder[Id]{1}
	s := Holder[Score]{1}
	i := Holder[int]{1}
	assert name_of_branch(h, true) == 'Id,Id'
	assert name_of_branch(s, false) == 'Score,Score'
	assert name_of_branch(i, true) == 'int,int'
	assert name_of_option(h) == 'Id'
	assert name_of_option(s) == 'Score'
	assert name_of_option(i) == 'int'
	assert name_of_ref(h) == 'Id'
	assert name_of_ref(s) == 'Score'
	assert name_of_ref(i) == 'int'
}

fn test_the_argument_is_an_element_in_a_callback() {
	h := Holder[Id]{1}
	s := Holder[Score]{1}
	assert h.all().map(h.names(it)) == ['Id,Id']
	assert s.all().map(s.names(it)) == ['Score,Score']
	assert s.all().map(|x| s.names(x)) == ['Score,Score']
	assert s.all().any(s.names(it) == 'Score,Score')
	assert names_of_elements(h) == 'Id,Id'
	assert names_of_elements(s) == 'Score,Score'
	assert names_of_elements(Holder[int]{1}) == 'int,int'
	assert count_of_elements(h, 'Id') == 1
	assert count_of_elements(s, 'Score') == 1
	assert count_of_elements(Holder[int]{1}, 'int') == 1
	ids := [Id(1), Id(2)]
	assert ids.map(h.names(it)) == ['Id,Id', 'Id,Id']
	assert ids.filter(h.names(it) == 'Id,Id').len == 2
	assert ids.any(|x| name(x) == 'Id')
	assert s.all().filter(|x| name(x) == 'Score').len == 1
	assert [ids].map(it.map(h.names(it)).join(' ')) == ['Id,Id Id,Id']
}

fn test_the_argument_is_made_of_an_element_in_a_callback() {
	h := Holder[Id]{1}
	s := Holder[Score]{1}
	assert h.all().map(h.names([it])) == ['Id,[]Id']
	assert h.all().map(h.names(h.same(it))) == ['Id,Id']
	assert s.all().map(s.names(it + it)) == ['Score,Score']
	assert s.all().map(s.names(-it)) == ['Score,Score']
	assert s.all().map(h.names(it)) == ['Id,Score']
}

fn list_of[U](value U) []U {
	return [value]
}

fn count_in_other_arrays[T](h Holder[T], names string) int {
	mut n := (h.all()).filter(h.names(it) == names).len
	n += h.all()[0..1].count(h.names(it) == names)
	n += h.all().map(it).count(h.names(it) == names)
	n += list_of(h.get()).count(h.names(it) == names)
	n += h.by_name().values().count(h.names(it) == names)
	if [h.value, h.value]!.map(h.names(it))[0] == names {
		n++
	}
	if [h.all()].map(h.names(it[0]))[0] == names {
		n++
	}
	return n
}

fn count_in_variables[T](h Holder[T], names string) int {
	values := h.all().clone()
	mut n := values.count(h.names(it) == names)
	for value in h.all() {
		n += values.count(h.names(value) == names)
	}
	for _, value in h.by_name() {
		n += values.count(h.names(value) == names)
	}
	return n
}

fn names_of_keys[T](h Holder[T], m map[T]string) []string {
	mut names := []string{}
	for key, _ in m {
		names << [1].map(h.names(key))
		names << h.names(key)
		names << name(key)
	}
	return names
}

fn names_of_operations[T](h Holder[T]) string {
	mut names := h.all().map(h.names(it + it))
	names << h.all().map(h.names(-it))
	names << h.all().map(h.names((it * it) - it))
	names << h.names(h.value + h.value)
	return names.join(' ')
}

fn test_the_argument_is_an_element_of_any_array_in_generic_code() {
	assert count_in_other_arrays(Holder[Id]{1}, 'Id,Id') == 7
	assert count_in_other_arrays(Holder[Score]{1}, 'Score,Score') == 7
	assert count_in_other_arrays(Holder[int]{1}, 'int,int') == 7
}

fn test_the_argument_is_an_element_of_a_variable_in_generic_code() {
	assert count_in_variables(Holder[Id]{1}, 'Id,Id') == 3
	assert count_in_variables(Holder[Score]{1}, 'Score,Score') == 3
	assert count_in_variables(Holder[int]{1}, 'int,int') == 3
}

fn test_the_argument_is_a_key_of_a_map_in_generic_code() {
	assert names_of_keys(Holder[Id]{1}, {
		Id(1): 'a'
	}) == ['Id,Id', 'Id,Id', 'Id']
	assert names_of_keys(Holder[int]{1}, {
		1: 'a'
	}) == ['int,int', 'int,int', 'int']
}

fn test_the_argument_is_an_operation_in_generic_code() {
	assert names_of_operations(Holder[Id]{1}) == 'Id,Id Id,Id Id,Id Id,Id'
	assert names_of_operations(Holder[Score]{1}) == 'Score,Score Score,Score Score,Score Score,Score'
	assert names_of_operations(Holder[int]{1}) == 'int,int int,int int,int int,int'
	h := Holder[Ratio]{1.5}
	assert names_of_operations(h) == 'Ratio,Ratio Ratio,Ratio Ratio,Ratio Ratio,Ratio'
	assert h.all().map(h.names(it + it)) == ['Ratio,Ratio']
}

fn test_the_argument_is_an_element_that_is_compared() {
	h := Holder[Id]{1}
	s := Holder[Score]{1}
	assert [Id(1), Id(2)].sorted(h.order(a) < h.order(b)) == [Id(2), Id(1)]
	scores := [Score(1), Score(2)]
	assert scores.sorted(s.order(a) < s.order(b)) == [Score(2), Score(1)]
	assert scores.sorted(|x, y| order_in(s, x) < order_in(s, y)) == [Score(2), Score(1)]
	assert scores.sorted(h.order(a) < h.order(b)) == scores
	mut values := scores.clone()
	values.sort(|x, y| s.order(x) < s.order(y))
	assert values == [Score(2), Score(1)]
}

type Value = bool | int | string

fn test_the_argument_is_in_an_expression_that_is_copied() {
	s := Holder[Score]{1}
	assert []string{len: 1, init: s.names(s.value + Score(index))} == ['Score,Score']
	for value in [Value(1), Value('a')] {
		of_branch := match value {
			int, string { s.names(s.value + s.value) }
			else { '' }
		}
		assert of_branch == 'Score,Score'
	}
}

fn test_the_arguments_are_variadic() {
	h := Holder[Id]{1}
	s := Holder[Score]{1}
	assert name_of_all(h.value, h.get()) == 'Id 2'
	assert name_of_all(...h.all()) == 'Id 1'
	assert name_of_all(s.value) == 'Score 1'
	assert name_of_all(1, 2) == 'int 2'
}

type Callback = fn (int) int

fn add_one(x int) int {
	return x + 1
}

fn test_the_alias_is_the_one_of_a_function_type() {
	h := Holder[Callback]{add_one}
	assert h.names(h.value) == 'Callback,Callback'
	assert h.names(h.get()) == 'Callback,Callback'
	assert name(h.value) == 'Callback'
}

struct Box[T] {
	item T
}

type Numbers = []int
type Ids = []Id
type IntBox = Box[int]
type IdBox = Box[Id]

fn item_of_lists[U](_ [][]U) string {
	return U.name
}

fn item_of_option[U](_ ?[]U) string {
	return U.name
}

fn item_of_map[U](_ map[string][]U) string {
	return U.name
}

fn item_of_ref[U](_ &Box[U]) string {
	return U.name
}

fn item_of_boxes[U](_ []Box[U]) string {
	return U.name
}

fn test_the_alias_of_a_container_is_inside_of_another_container() {
	numbers := Holder[Numbers]{[1]}
	assert item_of_lists(numbers.all()) == 'int'
	assert item_of_option(numbers.option()) == 'int'
	assert item_of_map(numbers.by_name()) == 'int'
	ids := Holder[Ids]{[Id(1)]}
	assert item_of_lists(ids.all()) == 'Id'
	box := Holder[IntBox]{Box[int]{1}}
	assert item_of_ref(box.ref()) == 'int'
	assert item_of_boxes(box.all()) == 'int'
	assert name(box.get().item) == 'int'
	id_box := Holder[IdBox]{Box[Id]{1}}
	assert item_of_ref(id_box.ref()) == 'Id'
	assert item_of_boxes(id_box.all()) == 'Id'
}
