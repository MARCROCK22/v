// The compiler reads the type of a field from the struct of the literal. A field with the name of
// a `string` field of another struct can have another type.
struct Own {
	name          int    = 5
	generic_types int    = 2
	text          string = 'own'
}

struct Box[T] {
	name T
}

struct Outer {
	inner Own
}

fn number(n int) string {
	return n.str()
}

fn test_operator_with_a_field_of_a_literal() {
	assert number(Own{}.name + 1) == '6'
	assert '${Own{}.name + 1}' == '6'
	sum := Own{ name: 7 }.name + 1
	assert sum == 8
	assert Own{}.generic_types + 1 == 3
	assert (Own{}).name * 2 == 10
	assert Outer{}.inner.name + 1 == 6
}

fn test_operator_with_a_field_of_a_generic_literal() {
	assert Box[int]{ name: 3 }.name + 1 == 4
	assert Box[string]{ name: 'a' }.name + 'b' == 'ab'
}

fn test_operator_with_a_field_of_an_updated_literal() {
	own := Own{
		text: 'changed'
	}
	assert Own{ ...own, name: 8 }.name + 1 == 9
	assert Own{ ...own, name: 8 }.text + '!' == 'changed!'
}
