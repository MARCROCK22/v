import left
import right

struct Item {
	own string = 'main'
}

type Both = left.Item | right.Item
type Reversed = right.Item | left.Item
type Three = left.Item | right.Item | Item
type Kinds = left.Kind | right.Kind
type Inner = left.Item | int
type Outer = right.Item | Inner

fn both_text(b Both) string {
	return match b {
		left.Item { 'left ${b.a}' }
		right.Item { '${b.name} ${b.b}' }
	}
}

fn reversed_text(r Reversed) string {
	return match r {
		left.Item { 'left ${r.a}' }
		right.Item { '${r.name} ${r.b}' }
	}
}

fn three_text(t Three) string {
	return match t {
		Item { t.own }
		left.Item { 'left ${t.a}' }
		right.Item { '${t.name} ${t.b}' }
	}
}

fn kind_text(k Kinds) string {
	return match k {
		left.Kind { 'left ${k} ${int(k)}' }
		right.Kind { 'right ${k} ${int(k)}' }
	}
}

fn outer_text(o Outer) string {
	if o is right.Item {
		return '${o.name} ${o.b}'
	}
	if o is Inner {
		return match o {
			left.Item { 'left ${o.a}' }
			int { 'int ${o}' }
		}
	}
	return 'none'
}

fn test_match() {
	assert both_text(left.Item{}) == 'left 1'
	assert both_text(right.Item{}) == 'right 2'
	assert reversed_text(left.Item{}) == 'left 1'
	assert reversed_text(right.Item{ b: 5 }) == 'right 5'
	assert three_text(Item{}) == 'main'
	assert three_text(left.Item{ a: 6 }) == 'left 6'
	assert three_text(right.Item{}) == 'right 2'
	assert kind_text(left.Kind.high) == 'left high 5'
	assert kind_text(right.Kind.high) == 'right high 9'
	assert outer_text(right.Item{}) == 'right 2'
	assert outer_text(Inner(left.Item{})) == 'left 1'
	assert outer_text(Inner(7)) == 'int 7'
}

fn test_is_and_as() {
	x := Both(left.Item{ a: 3 })
	y := Both(right.Item{ b: 4 })
	assert x is left.Item
	assert x !is right.Item
	assert y is right.Item
	assert y !is left.Item
	assert (x as left.Item).a == 3
	assert (y as right.Item).b == 4
	if y is right.Item {
		assert y.name == 'right'
	}
}

fn test_stored_values() {
	left_value := left.Item{
		a: 8
	}
	right_value := right.Item{
		b: 9
	}
	mut list := [Both(left_value), right_value]
	list << left_value
	list << right_value
	assert list.map(both_text(it)) == ['left 8', 'right 9', 'left 8', 'right 9']
	assert list[1] == Both(right_value)
	assert list[0] != list[1]
	by_name := {
		'l': Reversed(left_value)
		'r': right_value
	}
	assert reversed_text(by_name['l'] or { panic('l') }) == 'left 8'
	assert reversed_text(by_name['r'] or { panic('r') }) == 'right 9'
}

fn test_variants_named_inside_their_module() {
	assert right.mixed_text(right.own_mixed(4)) == 'right 4'
	assert right.mixed_text(right.Item{}) == 'right 2'
	assert right.mixed_text(left.Item{}) == 'left 1'
}
