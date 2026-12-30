// `o += x` updates the payload of an option that `o != none` narrowed, as `o++` does,
// and leaves it narrowed.
struct Vector {
	x int
	y int
}

fn (a Vector) + (b Vector) Vector {
	return Vector{a.x + b.x, a.y + b.y}
}

// The aliases declare their own operators, which their base types do not use.
type Meters = int

fn (a Meters) + (b Meters) Meters {
	return Meters(int(a) + int(b) + 100)
}

type Speed = Vector

fn (a Speed) + (b Speed) Speed {
	return Speed(Vector{a.x + b.x + 100, a.y + b.y})
}

type Seconds = int

struct Box {
mut:
	count  ?int
	name   ?string
	length ?Meters
}

fn (mut b Box) add(n int) {
	if b.count != none {
		b.count += n
	}
}

fn add_to_param(mut o ?Vector, v Vector) {
	if o != none {
		o += v
	}
}

fn test_local_option() {
	mut o := ?int(3)
	if o != none {
		o += 7
		assert o + 100 == 110
		o -= 1
		o *= 4
		o /= 3
		o %= 5
		assert o == 2
		o <<= 3
		o |= 1
		assert o + 0 == 17
		o **= 2
		assert o + 0 == 289
	}
	assert (o or { -1 }) == 289
	mut f := ?f64(1.5)
	if f != none {
		f += 1
		assert f * 2 == 5.0
	}
}

fn test_option_after_a_guard() {
	mut o := ?int(3)
	if o == none {
		return
	}
	o += 2
	assert o + 1 == 6
}

fn test_string_payload() {
	mut s := ?string('a')
	if s != none {
		s += 'b'
		s += '${s.len}'
		s += `c`
		assert s.len == 4
		assert s == 'ab2c'
	}
	assert (s or { '' }) == 'ab2c'
}

fn test_payload_with_an_operator() {
	mut v := ?Vector(Vector{1, 2})
	if v != none {
		v += Vector{10, 20}
		assert v.x == 11
	}
	assert (v or { Vector{} }) == Vector{11, 22}
}

fn test_payload_alias_with_an_operator() {
	mut o := ?Meters(Meters(1))
	if o != none {
		o += Meters(2)
		assert int(o) == 103
	}
	mut b := Box{
		length: Meters(1)
	}
	if b.length != none {
		b.length += Meters(2)
	}
	assert int(b.length or { Meters(-1) }) == 103
	mut lengths := [?Meters(Meters(1))]
	for mut length in lengths {
		if length != none {
			length += Meters(2)
		}
	}
	if lengths[0] != none {
		lengths[0] += Meters(3)
	}
	assert int(lengths[0] or { Meters(-1) }) == 206
	f := fn [mut o] () int {
		if o != none {
			o += Meters(2)
			return int(o)
		}
		return -1
	}
	assert f() == 205
	mut s := ?Speed(Speed(Vector{1, 2}))
	if s != none {
		s += Speed(Vector{3, 4})
		assert s.x == 104
	}
	mut t := ?Seconds(Seconds(1))
	if t != none {
		t += Seconds(2)
		assert int(t) == 3
	}
}

fn test_option_field() {
	mut b := Box{
		count: 1
		name:  'a'
	}
	if b.count != none {
		b.count += 2
		assert b.count + 1 == 4
	}
	if b.name != none {
		b.name += 'b'
		assert b.name.len == 2
	}
	b.add(4)
	assert (b.count or { -1 }) == 7
	assert (b.name or { '' }) == 'ab'
}

fn test_option_parameter() {
	mut o := ?Vector(Vector{1, 2})
	add_to_param(mut o, Vector{3, 4})
	assert (o or { Vector{} }) == Vector{4, 6}
	o = none
	add_to_param(mut o, Vector{3, 4})
	assert o == none
}

fn test_option_loop_variable() {
	mut options := [?int(1), ?int(none)]
	for mut o in options {
		if o != none {
			o += 5
		}
	}
	assert options.map(it or { -1 }) == [6, -1]
}

fn test_mutable_capture() {
	mut o := ?int(3)
	mut s := ?string('a')
	f := fn [mut o, mut s] () string {
		if o != none && s != none {
			o += 2
			s += 'b'
			return '${s}${o}'
		}
		return ''
	}
	assert f() == 'ab5'
	assert f() == 'abb7'
}
