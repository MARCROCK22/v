module mid

import value { Box, Real, Value }

const num = 11

pub const cv = Value{}
pub const cr = Real{}
pub const cl = []Value{len: 2}

pub struct Holder {
pub mut:
	a int
	v Value    = Value{}
	r Real     = Real{}
	l []Value  = [Value{}]
	m []Value  = []Value{len: 2}
	b Box[int] = Box[int]{}
}

pub struct Small {
pub mut:
	a int
	v Value = Value{}
}

pub struct Gs[T] {
pub:
	t T     = T{}
	v Value = Value{}
	r Real  = Real{}
	l []T   = []T{len: 2}
	m []Value = []Value{len: 2}
	c int = num
}

pub fn make() Value { return Value{} }

pub fn zero[T]() T { return T{} }

pub fn many[T]() []T { return []T{len: 2} }

pub fn both[T](t T) (Value, T) { return Value{}, T{} }

pub fn box[T]() Box[T] { return Box[T]{} }

pub struct Own {
pub:
	n int = 6
}

pub type OwnReal = int | string

pub fn own() Own { return Own{} }

pub fn own_real() string {
	r := OwnReal{}
	return match r {
		int { 'int' }
		string { 'string' }
	}
}

pub fn fields[T](t T) string {
	mut s := ''
	$for f in T.fields {
		v := Value{}
		r := Real{}
		s += '${f.name}${v.n}${value.name(r)} '
	}
	return s
}

pub fn mixed[T]() string {
	v := Value{}
	w := T{}
	l := [Value{}]
	m := []Value{len: 2}
	return '${v.n}${w.n}${l[0].n}${m[1].n}'
}
