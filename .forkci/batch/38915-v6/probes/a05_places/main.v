type Id = int

struct Holder[T] {
mut:
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) name() string {
	return T.name
}

fn (h Holder[T]) get() T {
	return h.value
}

type IdHolder = Holder[Id]

struct Box {
mut:
	h  IdHolder
	hs []IdHolder
	m  map[string]IdHolder
	o  ?IdHolder
	p  &IdHolder = unsafe { nil }
}

fn param(h IdHolder) string {
	return h.name() + ' ' + h.names(true) + ' ' + h.names[bool](true)
}

fn ref_param(h &IdHolder) string {
	return h.name() + ' ' + h.names(true)
}

fn mut_param(mut h IdHolder) string {
	h.value = 9
	return h.name() + ' ' + h.names(true)
}

fn ret() IdHolder {
	return IdHolder{
		value: 4
	}
}

fn opt() ?IdHolder {
	return ret()
}

const held = IdHolder{
	value: 8
}

fn main() {
	mut h := ret()
	mut b := Box{
		h: h
		hs: [h, h]
		m: {
			'a': h
		}
		o: h
		p: &h
	}
	println(param(h))
	println(ref_param(&h))
	println(mut_param(mut h))
	println(h.get())
	println(ret().name() + ' ' + ret().names(true))
	println(b.h.name() + ' ' + b.h.names(true))
	println(b.hs[0].name() + ' ' + b.hs[1].names(true))
	println(b.m['a'].name() + ' ' + b.m['a'].names(true))
	println(b.p.name() + ' ' + b.p.names(true))
	for x in b.hs {
		println(x.name() + ' ' + x.names(true))
	}
	println(b.hs.map(it.name()))
	if x := opt() {
		println(x.name() + ' ' + x.names(true))
	}
	y := opt() or { return }
	println(y.name() + ' ' + y.names(true))
	if o := b.o {
		println(o.name())
	}
	println(held.name() + ' ' + held.names(true))
}
