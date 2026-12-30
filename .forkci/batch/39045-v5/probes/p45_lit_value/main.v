struct Item {
mut:
	n int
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

struct Holder {
	at &Item
}

fn named(mut p Item) {
	old, k := p, 2
	single := p
	p.n += k
	println(old.n + single.n)
	println(sizeof(p))
	println(p)
}

fn main() {
	println('-- named')
	if true {
		mut v := Item{
			n: 1
		}
		named(mut v)
		println(v.n)
	}
	println('-- literal')
	if true {
		mut v := Item{
			n: 1
		}
		f := fn (mut p Item) {
			old, k := p, 2
			single := p
			p.n += k
			println(old.n + single.n)
			println(sizeof(p))
			println(p)
		}
		f(mut v)
		println(v.n)
	}
}
