struct Counter {
mut:
	n int
}

fn retarget(mut p &Counter, other &Counter) &Counter {
	old, _ := p, 1
	p = unsafe { other }
	return old
}

fn main() {
	first := &Counter{1}
	second := &Counter{2}
	mut p := unsafe { first }
	old := retarget(mut p, second)
	println(voidptr(old) == voidptr(first))
	println(voidptr(p) == voidptr(second))
	println(old.n)
}
