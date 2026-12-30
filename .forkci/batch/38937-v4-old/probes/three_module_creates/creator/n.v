module creator

import m

struct Circle {
	z string = 'mine'
}

fn (c Circle) area() int {
	return -1
}

enum Kind {
	b
	a
}

type Shape = string | Circle

type Num = string

interface HasArea {
	z string
}

const size = 'main'
const items = ['main']

fn twice(n int) int {
	return -n
}

fn find(n int) ?int {
	return -n
}

fn show(s Shape) string {
	return 'main'
}

fn same[T](x T) string {
	return 'main'
}

struct Own {
	box m.Box
}

pub fn show_all() {
	b := m.Box{}
	println("${b.a} ${b.b} ${b.c} ${b.d} ${b.e}")
	o := Own{}.box
	println("${o.a} ${o.b} ${o.c} ${o.d} ${o.e}")
	println("${size} ${items} ${twice(1)} ${show(Circle{})} ${int(Kind.b)} ${same(1)}")
}
