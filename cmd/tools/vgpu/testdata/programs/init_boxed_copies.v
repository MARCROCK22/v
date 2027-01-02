struct P {
mut:
	x int
	y int
}

type Su = P | int | []P

interface Any {
	get() int
}

fn (p P) get() int { return p.x }

struct H {
mut:
	a Any
}

fn show(a Any) int { return a.get() }

fn mk(p P) Any { return p }

fn case_0() {
	mut v := P{1, 2}
	a := Any(v)
	v.x = 5
	println(a.get())
}

fn case_1() {
	mut v := P{1, 2}
	mut l := []Any{}
	l << v
	v.x = 5
	println(l[0].get())
}

fn case_2() {
	mut v := P{1, 2}
	mut l := [Any(v)]
	v.x = 5
	println(l[0].get())
	l[0] = v
	v.x = 6
	println(l[0].get())
}

fn case_3() {
	mut v := P{1, 2}
	mut h := H{v}
	v.x = 5
	println(h.a.get())
	h.a = v
	v.x = 6
	println(h.a.get())
}

fn case_4() {
	mut v := P{1, 2}
	println(show(v))
	a := mk(v)
	v.x = 5
	println(a.get())
}

fn case_5() {
	mut ps := [P{1, 2}]
	mut l := []Any{}
	l << ps[0]
	a := Any(ps[0])
	ps[0].x = 9
	println(l[0].get())
	println(a.get())
	for p in ps { l << p }
	ps[0].x = 10
	println(l[1].get())
}

fn case_6() {
	mut ps := [P{1, 2}]
	mut a := Any(P{7, 8})
	a = ps[0]
	ps[0].x = 9
	println(a.get())
	mut v := ps[0]
	a = v
	v.x = 3
	println(a.get())
}

fn case_7() {
	mut v := P{1, 2}
	mut l := []Su{}
	l << v
	v.x = 5
	println(l)
	mut ps := [v]
	l << ps[0]
	ps[0].x = 9
	println(l)
	l << ps
	ps[0].x = 10
	println(l)
}

fn main() {
	case_0()
	case_1()
	case_2()
	case_3()
	case_4()
	case_5()
	case_6()
	case_7()
}
