struct Num {
	w int
}

struct Arr {
	elem_type &Type
}

type Type = Arr | Num

const num = Num{32}
const int_type = Type(num)

fn name(t &Type) string {
	return match t {
		Num { 'n${t.w}' }
		Arr { '[]' + name(t.elem_type) }
	}
}

fn same(t &Type) bool {
	return t == &int_type
}

fn a1() {
	println(name(&int_type))
}

fn a2() {
	b := Arr{ elem_type: &int_type }
	println(name(b.elem_type))
}

fn a3() {
	a := Type(Arr{ elem_type: &int_type })
	println(name(&a))
}

fn a4() {
	p := unsafe { &int_type }
	println(name(p))
}

fn a5() {
	a := [&int_type]
	println(name(a[0]))
}

fn main() {
	a1()
	a2()
	a3()
	a4()
	a5()
	println(same(&int_type))
}
