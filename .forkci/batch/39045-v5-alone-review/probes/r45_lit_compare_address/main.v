struct Item {
mut:
	n int
}

struct Holder {
	at &Item
}

fn (i &Item) twice() int {
	return i.n * 2
}

fn (mut i Item) add(k int) {
	i.n += k
}

fn number(i &Item) int {
	return i.n
}

fn change(mut i Item) {
	i.n += 5
}

fn retarget(mut p &Item, other &Item) {
	p = unsafe { other }
}

fn main() {
	mut v := &Item{
		n: 1
	}
	other := &Item{
		n: 2
	}
	f := fn (mut p &Item, other &Item) {
		println(voidptr(p) == voidptr(other))
		p = unsafe { other }
		println(voidptr(p) == voidptr(other))
	}
	f(mut v, other)
	println(v.n)
}
