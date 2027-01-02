// A value that is an alias in a sum type or in an option is printed with the `str` method of the
// alias, also after a check that narrows the value to it.
import os

type Id = int

fn (i Id) str() string {
	return 'number ${int(i)}'
}

fn (i Id) hex() string {
	return 'own hex'
}

type Key = Id

type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

type Ids = []int

fn (i Ids) str() string {
	return '${i.len} ids'
}

type Plain = i64

type Val = Id | Ids | Plain | Tag | f64

type KeyVal = Key | string

struct Box {
	value ?Id
	list  ?Ids
}

fn text_of_match(v Val) string {
	return match v {
		Id { '${v}' }
		Ids { '${v}' }
		Plain { '${v}' }
		Tag { '${v}' }
		f64 { '${v}' }
	}
}

fn text_of_option(o ?Id) string {
	if o != none {
		return '${o} ${o.str()} ${o.hex()}'
	}
	return 'none'
}

fn test_sum_type_value() {
	assert '${Val(Id(1))}' == 'Val(number 1)'
	assert Val(Id(1)).str() == 'Val(number 1)'
	assert '${[Val(Id(1)), Val(2.5)]}' == '[Val(number 1), Val(2.5)]'
	assert '${Val(Tag('t'))}' == "Val('#t')"
	assert '${Val(Ids([1, 2]))}' == 'Val(2 ids)'
	assert '${Val(Plain(3))}' == 'Val(Plain(3))'
	assert '${KeyVal(Key(4))}' == 'KeyVal(number 4)'
}

fn test_narrowed_sum_type_value() {
	v := Val(Id(1))
	if v is Id {
		assert '${v}' == 'number 1'
		assert v.str() == 'number 1'
	}
	if v !is Id {
		assert false
	} else {
		assert '${v}' == 'number 1'
	}
	assert text_of_match(Id(1)) == 'number 1'
	assert text_of_match(Ids([1, 2])) == '2 ids'
	assert text_of_match(Plain(3)) == '3'
	assert text_of_match(Tag('t')) == '#t'
	assert text_of_match(2.5) == '2.5'
}

fn test_narrowed_option() {
	o := ?Id(Id(3))
	if o != none {
		assert '${o}' == 'number 3'
		assert o.str() == 'number 3'
		assert o.hex() == 'own hex'
	}
	assert text_of_option(Id(4)) == 'number 4 number 4 own hex'
	assert text_of_option(none) == 'none'
	box := Box{
		value: Id(5)
		list:  Ids([1])
	}
	if box.value != none {
		assert '${box.value}' == 'number 5'
		assert box.value.str() == 'number 5'
	}
	if box.list != none {
		assert '${box.list}' == '1 ids'
	}
	mut captured := ?Id(Id(6))
	read_captured := fn [mut captured] () string {
		if captured != none {
			return '${captured} ${captured.str()} ${captured.hex()}'
		}
		return 'none'
	}
	assert read_captured() == 'number 6 number 6 own hex'
}

fn test_println_of_narrowed_value() {
	v := Val(Id(1))
	o := ?Id(Id(2))
	mut capture := os.stdio_capture() or { panic(err) }
	println(v)
	if v is Id {
		println(v)
	}
	if o != none {
		println(o)
	}
	out, _ := capture.finish()
	assert out.join('') == 'Val(number 1)\nnumber 1\nnumber 2\n'
}
