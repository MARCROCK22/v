struct Item {
mut:
	n int
}

struct Limits {
mut:
	size  int
	sides []int
	inner Item
}

struct Holder {
mut:
	l &Limits
}

struct Lists {
mut:
	sides []int
}

struct Tables {
mut:
	names map[string]int
}

const limits = Limits{
	sides: [1, 2]
}
const sides = [1, 2]
const names = {
	'a': 1
}
const literal = 1
const size = int(1)

fn (mut l Limits) grow() {
	l.size++
}

fn enlarge(mut l Limits) {
	l.size++
}

fn enlarge_item(mut i Item) {
	i.n++
}

fn f1() {
	limits.size = 3
}

fn f2() {
	limits.size++
}

fn f3() {
	limits.size += 3
}

fn f4() {
	sides << 3
}

fn f5() {
	sides[0] = 3
}

fn f6() {
	names['a'] = 3
}

fn f7() {
	limits.grow()
}

fn f8() {
	enlarge(mut limits)
}

fn f9() {
	limits.sides << 1
}

fn f10() {
	limits.sides[0]++
}

fn f11() {
	enlarge_item(mut limits.inner)
}

fn f12() {
	names.delete('a')
}

fn f13() {
	sides[0], sides[1] = sides[1], sides[0]
}

fn f14() {
	unsafe {
		limits.size = 3
	}
}

fn f15() {
	g := fn () {
		limits.size = 3
	}
	g()
}

fn f16() {
	for i in 0 .. 1 {
		limits.size = i
	}
}

fn f17() {
	defer {
		limits.size = 3
	}
}

fn f18() {
	if sides.len > 1 {
		limits.size = 3
	} else {
		sides << 1
	}
}

fn f19() {
	match sides.len {
		1 { limits.size = 3 }
		else { sides << 1 }
	}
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
}
