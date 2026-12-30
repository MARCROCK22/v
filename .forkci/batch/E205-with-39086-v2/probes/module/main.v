import work

struct Item {
	s string
}

fn main() {
	j := work.start(1)
	println(j.t.wait())
	println(j.u.wait()[0].n)
	k := work.start(Item{'q'})
	println(k.t.wait()[1].s)
	println(k.u.wait()[0].n)
}
