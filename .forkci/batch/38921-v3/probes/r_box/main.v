struct Box[T] {
mut:
	v T
}

fn (b Box[T]) with(x T) Box[T] {
	return Box[T]{
		v: x
	}
}

fn (b &Box[T]) pwith(x T) &Box[T] {
	return &Box[T]{
		v: x
	}
}

fn (b Box[T]) pair() (T, T) {
	return b.v, b.v
}

struct Hold {
	b Box[int]
	f Box[f32]
}

fn takes(b Box[int]) int {
	return b.v
}

fn ptakes(b &Box[int]) int {
	return b.v
}

fn ret() Box[int] {
	return Box{
		v: 1
	}.with(5)
}

fn pret() &Box[int] {
	return &Box[int]{
		v: 1
	}
}

fn pair() (int, int) {
	return Box{
		v: 8
	}.with(9).pair()
}

fn gen[T](x T) Box[T] {
	return Box{
		v: x
	}.with(x)
}

fn opt() ?Box[int] {
	return Box{
		v: 1
	}.with(6)
}

fn main() {
	println(takes(Box{ v: 1 }.with(2)))
	println(takes(Box[int]{ v: 1 }.with(2).with(3)))
	println(ptakes(Box{ v: 1 }.pwith(4)))
	h := Hold{
		b: Box{
			v: 1
		}.with(3)
		f: Box[f32]{
			v: 1
		}.with(1.5)
	}
	println(h.b.v)
	println(h.f.v)
	mut b := Box[int]{}
	b = Box{
		v: 1
	}.with(4)
	println(b.v)
	println(ret().v)
	println(pret().with(7).v)
	x, y := pair()
	println(x + y)
	println(gen('g').v)
	println(gen(2).v)
	println((opt() or { Box[int]{} }).v)
	println([Box{ v: 1 }.with(2)].len)
}
