module mid

import value2 { Real, Value }

pub struct Holder2 {
pub mut:
	a int
	v Value   = Value{}
	r Real    = Real{}
	l []Value = [Value{}]
}

pub struct Gs2[T] {
pub:
	t T     = T{}
	v Value = Value{}
	r Real  = Real{}
}

pub fn make2() Value { return Value{} }

pub fn cross() string {
	h := Holder{}
	i := Holder2{}
	g := Gs[int]{}
	j := Gs2[int]{}
	return '${h.v.n}${i.v.n}${g.v.n}${j.v.n}${Value{}.n}${make().n}${make2().n}'
}
