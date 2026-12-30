struct Container[T] {
	value T
}

fn (c Container[T]) id() int {
	return 1
}

type Text = Container[string]

fn test_generic_method_on_receiver_aliases_type() {
	t := Text{'test'}
	println(t.id())
	assert t.id() == 1
}

// An alias of a generic struct keeps the aliases in its type arguments: the methods of
// `IdContainer` are the ones of `Container[Id]`, not of `Container[int]`.

type Id = int

fn (i Id) tag() string {
	return 'id ${int(i)}'
}

type Name = string
type Ids = []int

type IdContainer = Container[Id]
type IdContainer2 = IdContainer
type NameContainer = Container[Name]
type IdsContainer = Container[Ids]
type IntContainer = Container[int]

fn (c Container[T]) names[U](_ U) string {
	return '${T.name} ${U.name}'
}

fn (c Container[T]) name() string {
	return T.name
}

fn (c &Container[T]) get() T {
	return c.value
}

fn (c IdContainer) own[U](u U) string {
	return c.name() + ', ' + c.names(u) + ', ' + c.get().tag()
}

struct ContainerUser {
	c  IdContainer
	cs []IdContainer
}

fn new_id_container(i int) IdContainer {
	return IdContainer{
		value: i
	}
}

fn names_of_id_container(c IdContainer) string {
	return c.name() + ', ' + c.names('a')
}

fn names_in_generic_function[X](x X) string {
	return new_id_container(1).names(x)
}

fn test_the_alias_of_a_generic_struct_has_an_alias_as_argument() {
	c := IdContainer{
		value: 1
	}
	assert c.name() == 'Id'
	assert c.names('a') == 'Id string'
	assert c.names[string]('a') == 'Id string'
	assert c.get().tag() == 'id 1'
	assert c.own(true) == 'Id, Id bool, id 1'
	assert IdContainer2{}.name() == 'Id'
	assert IdContainer2{}.names('a') == 'Id string'
	assert NameContainer{}.name() == 'Name'
	assert NameContainer{}.names(1) == 'Name int'
	assert IdsContainer{}.name() == 'Ids'
	assert IdsContainer{}.names(1) == 'Ids int'
	assert IntContainer{}.name() == 'int'
	assert IntContainer{}.names('a') == 'int string'
}

fn test_the_alias_of_a_generic_struct_is_a_field_a_result_or_an_element() {
	assert names_of_id_container(new_id_container(1)) == 'Id, Id string'
	assert new_id_container(2).get().tag() == 'id 2'
	assert names_in_generic_function('a') == 'Id string'
	u := ContainerUser{
		cs: [new_id_container(3)]
	}
	assert u.c.name() == 'Id'
	assert u.c.names('a') == 'Id string'
	assert u.cs[0].names('a') == 'Id string'
	assert u.cs.map(it.get().tag()) == ['id 3']
}

struct Base {}

pub fn (base Base) hello() string {
	return 'hello'
}

type Message = Base

fn hello[T](hello_impl T) string {
	return hello_impl.hello()
}

fn test_generic_method_on_alias_struct_receiver() {
	mut message := Message(Base{})
	ret1 := hello(message)
	println(ret1)
	assert ret1 == 'hello'

	ret2 := message.hello()
	println(ret2)
	assert ret2 == 'hello'
}

type MyAlias = f32

const two = MyAlias(2)

fn mul[T](a T, b T) T {
	return a * b
}

fn test_generic_alias_fn_op_call() {
	assert mul[MyAlias](two, two) == f32(4.0)
	assert mul[f32](two, two) == f32(4.0)
	assert two * two == f32(4.0)
}

type VkPresentModeKHR = u32

fn create_c_array[T](len u32) &T {
	return unsafe { &T(malloc(int(sizeof(T) * len))) }
}

fn test_generic_fn_cast_to_alias() {
	arr_vk := create_c_array[VkPresentModeKHR](5)

	println(typeof(arr_vk).name)
	assert typeof(arr_vk).name == '&VkPresentModeKHR'
	unsafe { free(arr_vk) }
}

struct Shared {
	val int
}

struct AA[T] {
	Shared
}

type AAint = AA[int]
type AAbool = AA[bool]

struct BB[T] {
	Shared
}

type BBint = BB[int]
type BBbool = BB[bool]

type CC = AAbool | AAint | BBbool | BBint

fn (c CC) str() string {
	return '${c.val}'
}

fn test_generic_sumtype_of_alias_generic_struct() {
	mut c := []CC{}
	c << AAint{
		val: 1
	}
	c << BBbool{
		val: 2
	}
	println('${c}')
	assert '${c}' == '[1, 2]'
}

type GenericMutSum = int | string

type GenericMutSumAlias = GenericMutSum

struct GenericMutSumHolder {
mut:
	value GenericMutSumAlias
}

fn set_generic_mut_sum[T](mut value T) {
	$if T.unaliased_typ is $sumtype {
		value = T(42)
	}
}

fn set_generic_mut_sum_field[T](mut value T) {
	$for field in T.fields {
		set_generic_mut_sum(mut value.$(field.name))
	}
}

fn test_generic_mut_sumtype_alias_field() {
	mut holder := GenericMutSumHolder{
		value: GenericMutSumAlias('before')
	}
	set_generic_mut_sum_field(mut holder)
	assert holder.value == GenericMutSumAlias(42)
}
