module main

import lib.app.zone

fn show(c zone.Conf) {
	println('${c.a} ${c.b} ${c.c} ${int(c.d)} ${int(c.e)} ${c.f} ${c.g} ${c.h} ${c.i} ${c.j} ${c.k} ${c.l.a} ${c.m or { 0 }} ${c.n}')
}

fn main() {
	show(zone.Conf{})
	show(zone.conf())
}
