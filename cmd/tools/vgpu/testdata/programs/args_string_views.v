// A string that is made again from the same bytes can share its text, unless they changed.
fn view(p &u8, n int) string {
	return unsafe {
		string{
			str: p
			len: n
		}
	}
}

fn main() {
	mut buf := [u8(`a`), `b`, `c`, `d`]
	p := unsafe { &buf[0] }
	a := view(p, 3)
	b := view(p, 3)
	println(a + b)
	buf[1] = `x`
	c := view(p, 3)
	println(c)
	println(view(p, 0).len)
	println(view(p, 4))
	println(unsafe { tos(p, 2) })
	l := unsafe {
		string{
			str:    p
			len:    3
			is_lit: 1
		}
	}
	println(l.is_lit)
	println(view(p, 3).is_lit)
	println(voidptr(l.str) == voidptr(c.str))
	mut n := 0
	for i in 0 .. 1000000 {
		n += view(p, i % 4).len
	}
	println(n)
}
