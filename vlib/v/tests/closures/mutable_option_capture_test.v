struct Point {
	x int
	y int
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
	}
	f()
	assert point_sum(p) == 3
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
}
