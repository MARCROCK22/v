struct Point {
mut:
	x int
	y int
}

fn (mut p Point) move_down() {
	p.y++
}

type Value = int | string

fn or_minus_one(o ?int) int {
	return o or { -1 }
}

fn move_right(mut o ?Point) {
	o = Point{
		x: 10
		y: 2
	}
}

fn point_sum(o ?Point) int {
	p := o or { return -1 }
	return p.x + p.y
}

fn value_text(o ?Value) string {
	v := o or { return 'none' }
	return match v {
		int { 'int ${v}' }
		string { 'string ${v}' }
	}
}

fn kind_and_value[T](x T) string {
	$if T is ?int {
		return 'option ${x or { -1 }}'
	} $else $if T is int {
		return 'int ${x + 100}'
	} $else {
		return T.name
	}
}

fn test_mutable_option_capture_is_passed_by_value() {
	mut o := ?int(3)
	mut empty := ?int(none)
	mut p := ?Point(Point{
		x: 1
		y: 2
	})
	mut v := ?Value(Value('a'))
	mut list := ?[]int([1, 2])
	f := fn [mut o, mut empty, mut p, mut v, mut list] () {
		assert or_minus_one(o) == 3
		assert or_minus_one(empty) == -1
		assert point_sum(p) == 3
		assert value_text(v) == 'string a'
		assert (list or { [] }) == [1, 2]
		o = 4
		empty = 5
		assert or_minus_one(o) == 4
		assert or_minus_one(empty) == 5
		o = none
		assert or_minus_one(o) == -1
	}
	f()
	assert or_minus_one(o) == 3
}

fn test_mutable_option_capture_in_if_guard() {
	mut o := ?int(3)
	mut empty := ?string(none)
	mut p := ?Point(Point{
		x: 1
		y: 2
	})
	f := fn [mut o, mut empty, mut p] () []string {
		mut seen := []string{}
		if v := o {
			seen << 'int ${v}'
		}
		if v := empty {
			seen << 'string ${v}'
		} else {
			seen << 'no string'
		}
		if v := p {
			seen << 'point ${v.x + v.y}'
		}
		return seen
	}
	assert f() == ['int 3', 'no string', 'point 3']
}

fn test_mutable_option_capture_is_copied() {
	mut o := ?int(3)
	f := fn [mut o] () {
		c := o
		mut d := ?int(none)
		d = o
		options := [o]
		o = 7
		assert or_minus_one(c) == 3
		assert or_minus_one(d) == 3
		assert or_minus_one(options[0]) == 3
		assert or_minus_one(o) == 7
	}
	f()
}

fn test_mutable_option_capture_is_returned() {
	mut o := ?int(3)
	f := fn [mut o] () ?int {
		return o
	}
	assert or_minus_one(f()) == 3
}

fn test_mutable_option_capture_in_nested_closure() {
	mut o := ?int(3)
	f := fn [mut o] () int {
		g := fn [mut o] () int {
			c := o
			if v := o {
				return v + or_minus_one(c) + or_minus_one(o)
			}
			return 0
		}
		return g()
	}
	assert f() == 9
}

fn test_mutable_option_capture_narrowed_to_its_value() {
	mut o := ?int(3)
	f := fn [mut o] () {
		assert kind_and_value(o) == 'option 3'
		if o != none {
			assert or_minus_one(o) == 3
			assert kind_and_value(o) == 'int 103'
			c := o
			assert c + 1 == 4
		}
	}
	f()
}

fn test_mutable_option_capture_changes_while_narrowed() {
	mut o := ?int(3)
	mut list := ?[]int([1])
	f := fn [mut o, mut list] () {
		if o != none {
			o = 5
			assert kind_and_value(o) == 'int 105'
			assert [o] == [5]
			o++
		}
		assert or_minus_one(o) == 6
		if list != none {
			list << 2
			assert list.len == 2
		}
		assert (list or { [] }) == [1, 2]
		if o == none {
			assert false
		} else {
			assert kind_and_value(o) == 'int 106'
		}
		o = none
		assert o == none
	}
	f()
}

fn age_count(o ?map[string]int) int {
	ages := (o or { return -1 }).clone()
	return ages.len
}

fn test_parts_of_a_narrowed_mutable_option_capture_change() {
	mut p := ?Point(Point{
		x: 1
		y: 2
	})
	mut list := ?[]int([1, 2])
	mut ages := ?map[string]int({
		'a': 1
	})
	f := fn [mut p, mut list, mut ages] () {
		if p != none {
			p.x += 5
			p.move_down()
			assert p.x == 6
		}
		assert point_sum(p) == 9
		if list != none {
			list[0] = 9
			list[1]++
			list << 4
			assert list == [9, 3, 4]
		}
		assert (list or { [] }) == [9, 3, 4]
		if ages != none {
			ages['a'] += 2
			ages['b'] = 5
			ages['b']++
			assert ages['a'] == 3
			assert ages['b'] == 6
		}
		assert age_count(ages) == 2
	}
	f()
	assert point_sum(p) == 3
}

fn age_of(o ?map[string]int, name string) int {
	ages := (o or { return -1 }).clone()
	return ages[name]
}

fn test_elements_of_a_narrowed_optional_map_change() {
	mut nested := ?map[string]map[string]int({
		'a': {
			'b': 1
		}
	})
	mut lists := ?map[string][]int({
		'a': [1]
	})
	f := fn [mut nested, mut lists] () {
		if nested != none {
			nested['a']['b'] += 1
			nested['a']['b']++
			assert nested['a']['b'] == 3
		}
		if lists != none {
			lists['a'] << 2
			lists['a'][0] += 8
			assert lists['a'] == [9, 2]
		}
	}
	f()
	mut all := [?map[string]int({
		'a': 1
	})]
	for mut ages in all {
		if ages != none {
			ages['a'] += 2
			ages['a']++
		}
	}
	assert age_of(all[0], 'a') == 4
}

fn test_mutable_capture_of_an_optional_reference_narrowed() {
	mut p := ?&Point(&Point{
		x: 6
	})
	f := fn [mut p] () {
		if p != none {
			assert '${p.x}' == '6'
			assert dump(p).x == 6
			q := dump(p)
			assert q.x == 6
			assert [p][0].x == 6
			assert kind_and_value(p) == '&Point'
		}
	}
	f()
}

fn test_text_of_a_narrowed_option() {
	mut p := ?Point(Point{
		x: 1
		y: 2
	})
	mut r := ?&Point(&Point{
		x: 1
		y: 2
	})
	mut v := ?Value(Value('a'))
	text := 'Point{\n    x: 1\n    y: 2\n}'
	if p != none && r != none && v != none {
		assert p.str() == text
		assert r.str() == '&' + text
		assert v.str() == Value('a').str()
	}
	f := fn [mut p, mut r, mut v, text] () {
		if p != none && r != none && v != none {
			assert p.str() == text
			assert r.str() == '&' + text
			assert v.str() == Value('a').str()
		}
	}
	f()
	mut points := [p]
	for mut q in points {
		if q != none {
			assert q.str() == text
		}
	}
}

fn x_of_reference(p ?&Point) int {
	return if q := p { q.x } else { -1 }
}

fn test_assignment_to_a_mutable_capture_of_an_optional_reference() {
	mut p := ?&Point(none)
	f := fn [mut p] () {
		assert x_of_reference(p) == -1
		p = &Point{
			x: 6
		}
		assert x_of_reference(p) == 6
		p = none
		assert x_of_reference(p) == -1
	}
	f()
}

fn test_mutable_option_capture_as_mutable_argument() {
	mut p := ?Point(Point{
		x: 1
		y: 2
	})
	f := fn [mut p] () {
		move_right(mut p)
		assert point_sum(p) == 12
		p = Point{}
		if p != none {
			move_right(mut p)
		}
		assert point_sum(p) == 12
	}
	f()
	assert point_sum(p) == 3
	mut points := [p]
	for mut q in points {
		if q != none {
			move_right(mut q)
		}
	}
	assert point_sum(points[0]) == 12
}

fn replace_reference(mut o ?&Point) {
	o = &Point{
		x: 7
	}
}

fn test_narrowed_optional_reference_as_mutable_argument() {
	mut points := [?&Point(&Point{
		x: 6
	})]
	for mut p in points {
		if p != none {
			replace_reference(mut p)
		}
	}
	assert x_of_reference(points[0]) == 7
}

fn sum_in_closure(mut p ?Point) int {
	f := fn [mut p] () int {
		return point_sum(p)
	}
	return f()
}

fn test_mutable_capture_of_an_option_parameter() {
	mut p := ?Point(Point{
		x: 1
		y: 2
	})
	assert sum_in_closure(mut p) == 3
	p = none
	assert sum_in_closure(mut p) == -1
}

fn test_mutable_option_loop_variable() {
	mut options := [?int(3), ?int(none)]
	mut seen := []string{}
	for mut o in options {
		seen << '${or_minus_one(o)}'
		if v := o {
			seen << 'some ${v}'
		}
		if o != none {
			seen << kind_and_value(o)
		}
	}
	assert seen == ['3', 'some 3', 'int 103', '-1']
	for mut o in options {
		if o != none {
			o = 5
			o++
		} else {
			o = 1
		}
	}
	assert options.map(or_minus_one(it)) == [6, 1]
}

fn test_mutable_option_in_a_declaration_of_several_variables() {
	mut o := ?int(3)
	f := fn [mut o] () string {
		mut old, step := o, 2
		o = 7
		old = or_minus_one(old) + step
		return '${or_minus_one(old)} ${or_minus_one(o)}'
	}
	assert f() == '5 7'
	mut options := [?int(3), ?int(none)]
	mut seen := []int{}
	for mut option in options {
		first, second := option, option
		option = 9
		seen << or_minus_one(first) + or_minus_one(second)
	}
	assert seen == [6, -2]
}

fn retarget(mut p &Point, other &Point) &Point {
	old, _ := p, 1
	p = unsafe { other }
	return old
}

fn coordinate_sum(p &Point) int {
	return p.x + p.y
}

fn retarget_after_call(mut p &Point, other &Point) &Point {
	sum, old := coordinate_sum(p), p
	p = unsafe { other }
	assert sum == 2
	return old
}

fn test_reference_in_a_declaration_of_several_variables() {
	a := &Point{1, 1}
	b := &Point{2, 2}
	mut p := unsafe { a }
	old := retarget(mut p, b)
	assert voidptr(old) == voidptr(a)
	assert voidptr(p) == voidptr(b)
	mut q := unsafe { a }
	old_after_call := retarget_after_call(mut q, b)
	assert voidptr(old_after_call) == voidptr(a)
	assert voidptr(q) == voidptr(b)
	replace := fn (mut current &Point, other &Point) int {
		before, step := current, 10
		current = unsafe { other }
		return before.x + step
	}
	mut r := unsafe { a }
	assert replace(mut r, b) == 11
	assert voidptr(r) == voidptr(b)
	mut references := [a, b]
	mut addresses := []voidptr{}
	for mut item in references {
		copied, _ := item, 1
		addresses << voidptr(copied)
	}
	assert addresses == [voidptr(a), voidptr(b)]
}
