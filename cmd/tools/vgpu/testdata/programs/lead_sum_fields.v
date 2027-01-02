struct Ax {
	name string
mut:
	pos  int
	list []int
	tag  u8
}

struct Bx {
mut:
	tag  u8
	list []int
	pos  int
}

type Sx = Ax | Bx
type Tx = Bx | Sx

struct Holder {
mut:
	value Sx = Bx{}
}

fn move(mut list []Tx, by int) {
	for mut t in list {
		if t.pos >= 3 {
			t.pos -= by
		} else {
			t.pos += by * 10
		}
	}
}

fn main() {
	mut a := Sx(Bx{
		pos: 2
	})
	b := a
	a.pos = 9
	a.tag = 200
	a.tag += 100
	println('${a.pos} ${b.pos} ${a.tag} ${b.tag}')
	mut list := [Sx(Ax{
		name: 'x'
		pos:  1
	}), Bx{
		pos: 5
	}]
	other := list.clone()
	first := list[0]
	for mut s in list {
		s.pos += 10
	}
	println('${list[0].pos} ${list[1].pos} ${other[0].pos} ${other[1].pos} ${first.pos}')
	mut t := [Tx(Sx(Ax{
		name: 'x'
		pos:  1
	})), Bx{
		pos: 3
	}]
	t2 := t.clone()
	for mut s in t {
		s.pos *= 7
	}
	t[0].pos++
	println('${t[0].pos} ${t[1].pos} ${t2[0].pos} ${t2[1].pos}')
	move(mut t, 2)
	println('${t[0].pos} ${t[1].pos} ${t2[0].pos} ${t2[1].pos}')
	v := Bx{
		pos: 4
	}
	mut e := Sx(v)
	e.pos = 6
	println('${v.pos} ${e.pos}')
	mut h := Holder{}
	g := h
	h.value.pos = 3
	h.value.list = [1, 2]
	k := h
	h.value.pos++
	h.value.list = [4]
	println('${g.value.pos} ${k.value.pos} ${h.value.pos} ${k.value.list} ${h.value.list}')
	t.sort(a.pos < b.pos)
	println(t)
}
