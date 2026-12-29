struct ValueMenu {
	name string
}

fn (mut v ValueMenu) resp(resp []u8) {
	println('menu ${v.name} ${resp}')
}

fn value_resp[T](mut t T, r []u8) {
	$if T is $array {
		value_array_resp(mut t, r)
	}
}

fn value_array_resp[T](mut t T, r []u8) {
	$if T is []ValueMenu {
		for _, mut i in t { // mut i -> C error
			i.resp(r)
		}
		for i := 0; i < t.len; i++ { // WORKAROUND
			t[i].resp(r)
		}
	}
}

struct Colors {
mut:
	normal []ValueMenu = [ValueMenu{'blink'}, ValueMenu{'hue'}]
}

fn (c &Colors) resp(resp []u8) {
	$for f in c.fields {
		mut m := c.$(f.name)
		value_resp(mut m, resp)
	}
}

fn test_main() {
	colors := &Colors{}
	colors.resp([u8(0), 1, 2])
	assert true
}

fn type_and_value[T](x T) string {
	return '${T.name}:${x}'
}

fn same[T](x T) T {
	return x
}

fn (m ValueMenu) type_and_value[T](x T) string {
	return '${T.name}:${x}'
}

fn first_type_and_value[T](mut list []T) string {
	for mut x in list {
		return type_and_value(x)
	}
	return ''
}

// The variable is stored as a reference to the element, but its type is the element's.
fn test_for_mut_variable_as_generic_argument() {
	mut seen := []string{}
	mut list := [1, 2]
	for mut x in list {
		x++
		seen << type_and_value(x)
		y := same(x)
		x++
		assert y == x - 1
	}
	for i, mut x in list {
		seen << type_and_value(x) + ' at ${i}'
	}
	assert list == [3, 4]
	mut fixed := [5, 6]!
	for mut x in fixed {
		seen << type_and_value(x)
	}
	mut words := {
		'a': 'b'
	}
	for _, mut x in words {
		seen << type_and_value(x)
	}
	mut lists := [[7]]
	for mut x in lists {
		seen << type_and_value(x)
	}
	assert seen == ['int:2', 'int:3', 'int:3 at 0', 'int:4 at 1', 'int:5', 'int:6', 'string:b',
		'[]int:[7]']
	assert first_type_and_value(mut list) == 'int:3'
}

fn test_for_mut_variable_of_references_as_generic_argument() {
	mut menus := [&ValueMenu{'blink'}]
	for mut m in menus {
		assert same(m).name == 'blink'
		assert type_and_value(m).starts_with('&ValueMenu:')
	}
}

fn test_for_mut_variable_as_generic_method_argument() {
	mut list := [1]
	for mut x in list {
		assert ValueMenu{}.type_and_value(x) == 'int:1'
	}
}
