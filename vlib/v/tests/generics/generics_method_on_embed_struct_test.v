// Context is the receiver shared by the dispatch and handler checks.
pub struct Context {}

pub fn (mut ctx Context) default_route() string {
	println('from Context')
	return 'from Context'
}

struct App {
	Context
}

struct Other {
	Context
}

pub fn (mut app Other) default_route() string {
	println('from Other')
	return 'from Other'
}

fn test_generic_call_dispatches_to_embedded_or_overridden_method() {
	mut app := &App{}
	ret1 := call_generic(mut app)
	assert ret1 == 'from Context'
	mut other := &Other{}
	ret2 := call_generic(mut other)
	assert ret2 == 'from Other'
}

fn call_generic[T](mut app T) string {
	return app.default_route()
}

pub type Handler[T] = fn (mut T) bool

struct Collector[T] {
mut:
	handlers []Handler[T]
}

pub fn (mut c Collector[T]) use(func Handler[T]) {
	c.handlers << func
}

fn handler(mut ctx Context) bool {
	println('from test_handler!')
	return true
}

pub struct MainStruct {
	Collector[Context]
}

fn test_generics_with_embed_generic_method_call() {
	mut s := MainStruct{}

	s.use(handler)

	assert s.handlers.len == 1
}

// A method of a generic struct that repeats the type parameter of its receiver,
// `fn (h Holder[T]) own[T]() T`, called through a struct that embeds
// `Holder[int]`: its `T` is the one of the embedded struct, as without the
// repeated `[T]`. V3 said `could not infer generic type T in call to own`.

struct Holder[T] {
	item T
}

fn (h Holder[T]) own[T]() T {
	return h.item
}

fn (h Holder[T]) plain() T {
	return h.item
}

struct IntHolder {
	Holder[int]
}

struct NameHolder {
	Holder[string]
	label string
}

fn test_a_method_with_its_own_type_parameter_through_an_embed() {
	h := IntHolder{
		Holder: Holder[int]{
			item: 4
		}
	}
	assert h.plain() == 4
	assert h.own() == 4
	n := NameHolder{
		Holder: Holder[string]{
			item: 'ana'
		}
		label:  'l'
	}
	assert n.own() == 'ana'
	assert n.own().len == 3
}

// The same with a type parameter that the receiver does not have, and generic structs
// that embed the generic receiver: its `T` is not always the one of the outer struct.

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name} ${U.name}'
}

fn (h &Holder[T]) show[U](u U) string {
	return '${h.item} ${u}'
}

fn (mut h Holder[T]) put[U](item T, u U) string {
	h = Holder[T]{
		item: item
	}
	return h.show(u)
}

struct Outer[T] {
	Holder[T]
}

struct Top[T] {
	Outer[T]
}

struct Swapped[A, B] {
	Holder[[]B]
	extra A
}

struct Twice[A, B] {
	Swapped[B, A]
}

struct Fixed[T] {
	Holder[int]
	extra T
}

type IntHolderAlias = Holder[int]

struct ByAlias[T] {
	IntHolderAlias
	extra T
}

struct PlainByAlias {
	IntHolderAlias
}

struct Own[T] {
	Holder[T]
}

fn (o Own[T]) names[U](_ U) string {
	return 'own ${T.name} ${U.name}'
}

fn (o Outer[T]) from_method[U](u U) string {
	return o.names(u) + ', ' + o.names[bool](true)
}

fn from_function[T, U](o Outer[T], u U) string {
	return o.names(u) + ', ' + o.names[U](u)
}

fn from_function_of_any[T](o T) string {
	return o.names(1) + ', ' + o.names[bool](true)
}

fn test_a_generic_method_through_a_generic_struct_that_embeds_its_receiver() {
	assert Outer[string]{}.names(1) == 'string int'
	assert Outer[string]{}.names[int](1) == 'string int'
	assert Top[string]{}.names(1) == 'string int'
	assert Top[string]{}.names[int](1) == 'string int'
	assert Fixed[string]{}.names(true) == 'int bool'
	assert Fixed[string]{}.names[bool](true) == 'int bool'
	assert Own[string]{}.names(1) == 'own string int'
	assert Own[string]{}.names[int](1) == 'own string int'
}

fn test_the_type_arguments_of_the_outer_struct_are_in_another_order() {
	assert Swapped[int, string]{}.names(true) == '[]string bool'
	assert Swapped[int, string]{}.names[bool](true) == '[]string bool'
	assert Twice[int, string]{}.names(true) == '[]int bool'
	assert Twice[int, string]{}.names[bool](true) == '[]int bool'
}

fn test_the_receiver_is_embedded_by_an_alias() {
	assert ByAlias[string]{}.names(true) == 'int bool'
	assert ByAlias[string]{}.names[bool](true) == 'int bool'
	assert PlainByAlias{}.names(true) == 'int bool'
	assert PlainByAlias{}.names[bool](true) == 'int bool'
}

fn test_a_generic_method_with_a_reference_receiver_through_a_generic_struct() {
	mut o := Outer[string]{}
	assert o.put('a', 1) == 'a 1'
	assert o.put[int]('b', 2) == 'b 2'
	assert o.show(true) == 'b true'
	assert o.show[bool](true) == 'b true'
	assert o.item == 'b'
}

fn test_a_generic_method_of_an_embedded_receiver_in_generic_code() {
	assert Outer[string]{}.from_method(1) == 'string int, string bool'
	assert from_function(Outer[string]{}, 1) == 'string int, string int'
	assert from_function_of_any(Outer[string]{}) == 'string int, string bool'
	assert from_function_of_any(Twice[int, string]{}) == '[]int int, []int bool'
}

type HeldId = int
type HeldIdOuter = Outer[HeldId]

fn test_the_type_argument_of_the_outer_struct_is_an_alias() {
	assert Outer[HeldId]{}.names(1) == 'HeldId int'
	assert Outer[HeldId]{}.names[bool](true) == 'HeldId bool'
	assert HeldIdOuter{}.names(1) == 'HeldId int'
	assert HeldIdOuter{}.names[bool](true) == 'HeldId bool'
	assert Top[HeldId]{}.names(1) == 'HeldId int'
}

struct Base {
	i int
}

struct Base1 {
	Base
}

struct Base2 {
	Base
}

struct Struct1 {
	Base1
}

struct Struct1O {
	Struct1
}

struct Struct2 {
	Base2
}

struct Struct2O {
	Struct2
}

fn (b &Base) func[T]() T {
	t := T{
		i: b.i
	}
	if t.i == 0 {
	}
	return t
}

fn test_generic_fn_with_embedded_structs() {
	s1 := Struct1{}
	s2 := Struct2{}
	res1 := s1.func[Struct1O]()
	res2 := s2.func[Struct2O]()

	assert res1.i == 0
	assert res2.i == 0
}

struct Foo[T] {
	field T
}

struct Bar[T] {
	Foo[T]
}

struct Baz[T] {
	Bar[T]
}

struct OneLevelEmbed[T] {
	Foo[T]
}

fn test_one_level_generic_embed_field() {
	m := OneLevelEmbed[int]{}
	assert m.field == 0
}

struct MultiLevelEmbed[T] {
	Baz[T]
}

fn test_multi_level_generic_embed_field() {
	m := MultiLevelEmbed[int]{}
	assert m.field == 0
}

struct EmbeddedChoiceValue {
	value int
}

struct EmbeddedChoiceOther {
	other int
}

type EmbeddedChoice = EmbeddedChoiceOther | EmbeddedChoiceValue

fn embedded_choice_value(m MultiLevelEmbed[EmbeddedChoice]) int {
	if m.field is EmbeddedChoiceValue {
		return m.field.value
	}
	return 0
}

fn test_multi_level_generic_embed_smartcast() {
	m := MultiLevelEmbed[EmbeddedChoice]{ field: EmbeddedChoiceValue{ value: 42 } }
	assert embedded_choice_value(m) == 42
}
