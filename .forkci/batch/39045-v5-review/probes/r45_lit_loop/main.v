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
	f := fn (mut p &Item) {
		for i in 0 .. 3 {
			old, k := p, i
			p.n += k
			println(old.n)
		}
	}
	f(mut v)
	println(v.n)
}
