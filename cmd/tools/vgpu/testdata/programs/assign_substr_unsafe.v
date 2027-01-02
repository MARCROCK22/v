fn main() {
	s := 'hello world'
	p := unsafe { s.substr_unsafe(0, 5) }
	println('${p} ${p.len} ${p.str == s.str} ${p.is_lit}')
	q := unsafe { s.substr_unsafe(6, 11) }
	println('${q} ${q.len} ${voidptr(q.str) == unsafe { voidptr(s.str + 6) }}')
	r := unsafe { q.substr_unsafe(1, 3) }
	println('${r} ${voidptr(r.str) == unsafe { voidptr(s.str + 7) }} ${r.is_lit}')
	d := s.clone()
	e := unsafe { d.substr_unsafe(2, 2147483647) }
	println('${e} ${e.len} ${e.is_lit} ${e.str == d.str} ${e == 'llo world'}')
	println(unsafe { d.substr_unsafe(3, 3) }.len)
}
