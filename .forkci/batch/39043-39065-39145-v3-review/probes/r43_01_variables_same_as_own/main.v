import config

struct Holder {
mut:
	l &config.Limits
}

struct Wrap {
mut:
	h Holder
}

fn read(l &config.Limits) int {
	return l.size
}

fn f1() {
	l := &config.limits
	println(l.size)
}

fn f2() {
	mut l := &config.limits
	l.size = 3
}

fn f3() {
	mut l := &config.Limits{}
	l = &config.limits
	l.size = 3
}

fn f4() {
	a, b := &config.limits, 3
	println(a.size + b)
}

fn f5() {
	mut a, mut b := &config.limits, 3
	a.size = b
	b++
}

fn f6() {
	g := fn () {
		mut l := &config.limits
		l.size = 3
	}
	g()
}

fn f7() {
	l := &(config.limits)
	println(l.size)
}

fn f8() {
	l := &config.limits.size
	println(*l)
}

fn f9() {
	mut l := &config.limits.size
	unsafe {
		*l = 3
	}
}

fn f10() {
	l := &config.sides
	println(l.len)
}

fn f11() {
	mut l := &config.sides
	println(l.len)
}

fn f12() {
	l := &config.names
	println(l.len)
}

fn f13() {
	l := &config.size
	println(*l)
}

fn f14() {
	l := &config.text
	println(*l)
}

fn f15() {
	l := &config.ratio
	println(*l)
}

fn f16() {
	l := unsafe { &config.limits }
	println(l.size)
}

fn f17() {
	mut l := unsafe { &config.limits }
	l.size = 3
}

fn f18() {
	_ = &config.limits
}

fn f19() {
	l := voidptr(&config.limits)
	println(l != unsafe { nil })
}

fn f20() {
	println(read(&config.limits))
}

fn main() {
	f1()
	f2()
	f3()
	f4()
	f5()
	f6()
	f7()
	f8()
	f9()
	f10()
	f11()
	f12()
	f13()
	f14()
	f15()
	f16()
	f17()
	f18()
	f19()
	f20()
}
