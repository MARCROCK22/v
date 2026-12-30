module main

import re

fn main() {
	limit := 1
	rate := 9.5
	mut few := ['a']
	mut many := ['b']
	p, q := &limit, &rate
	r, s := &few, &many
	few << 'c'
	many << 'd'
	println('${*p} ${*q} ${r.len} ${s.len}')
	println('${*re.address(1)} ${*re.address('x')} ${*re.half(1)}')
	println('${re.dynamic(1)} ${re.dynamic('x')} ${re.same()}')
	d := re.D{}
	println('${*d.p} ${d.m}')
}
