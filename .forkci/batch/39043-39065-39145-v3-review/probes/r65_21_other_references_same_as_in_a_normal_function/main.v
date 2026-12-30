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
	l := &limits
	println(l.size)
}

fn f2() {
	mut l := &limits
	l.size = 3
}

fn f3() {
	mut refs := []&Limits{}
	refs << &limits
	println(refs.len)
}

fn f4() {
	mut h := Holder{
		l: &limits
	}
	h.l.size = 3
}

fn f5() {
	mut b := Lists{
		sides: sides
	}
	b.sides[0] = 3
}

fn f6() {
	mut t := Tables{
		names: names
	}
	t.names['a'] = 3
}

fn f7() {
	p := &literal
	println(*p)
}

fn f8() {
	p := &size
	println(*p)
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
}
