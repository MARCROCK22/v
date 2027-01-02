struct S {
mut:
	f u8
}

struct T {
mut:
	f u8
	g [3]u8
}

fn id(s S) S { return s }

fn idt(s T) T { return s }

fn case_0() {
	mut a := [S{1}, S{3}]!
	for i, mut x in a {
		println(i)
		x.f += 10
		println(x)
	}
	println(a)
}

fn case_1() {
	mut a := [S{1}, S{3}]!
	for mut x in a { x.f += 10 }
	println(a)
}

fn case_2() {
	mut a := [S{1}, S{3}]
	for mut x in a { x.f += 10 }
	println(a)
}

fn case_3() {
	mut a := [T{ f: 1 }, T{ f: 3 }]!
	for mut x in a { x.f += 10 }
	println(a)
}

fn case_4() {
	mut a := [id(S{1}), id(S{3})]!
	println(a)
	for mut x in a { x.f += 10 }
	println(a)
}

fn case_5() {
	for r in 0 .. 3 {
		mut a := [S{1}, S{3}]!
		for i, mut x in a {
			if r % 2 == 1 {
				println(x.f)
				continue
			}
			x.f += 10
		}
		println(a)
	}
}

fn case_6() {
	for r in 0 .. 3 {
		mut a := [S{1}, S{3}]!
		for i, mut x in a {
			x.f += 10
		}
		println(a)
	}
}

fn main() {
	case_0()
	case_1()
	case_2()
	case_3()
	case_4()
	case_5()
	case_6()
}
