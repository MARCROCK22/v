enum Color {
	red
	green
}

fn (c Color) next() Color {
	return if c == .red { Color.green } else { Color.red }
}

struct Rec {
	s string
	n int
}

fn (r Rec) up() Rec {
	return Rec{
		...r
		n: r.n + 1
	}
}

struct Hold {
	a []int
	m map[string]int
	c Color
	r Rec
}

fn ints(a []int) []int {
	return a
}

fn f32s(a []f32) []f32 {
	return a
}

fn cols(a []Color) []Color {
	return a
}

fn mp(m map[string]int) map[string]int {
	return m
}

fn need(s string) string {
	return s
}

fn u64s(x u64) u64 {
	return x
}

fn ret() []int {
	return [7, 8].clone()
}

fn retm() map[string]int {
	return {
		'z': 1
	}.clone()
}

fn retc() Color {
	return Color.green.next()
}

fn main() {
	println(ints([1, 2].clone()))
	println(ints([]int{len: 2, init: index}.clone()))
	println(ints([1, 2, 3][1..].clone()))
	println(f32s([f32(1), 2].clone()))
	println(f32s([f32(1.5), 2].map(it * 2)))
	println(cols([Color.red, .green].reverse()))
	println(mp({ 'a': 1 }.clone()))
	println(ret())
	println(retm())
	println(retc())
	r := Rec{'s', 1}
	h := Hold{
		a: [3].repeat(2)
		m: {
			'b': 2
		}.clone()
		c: Color.red.next()
		r: Rec{
			...r
			s: 't'
		}.up()
	}
	println('${h.a} ${h.m} ${h.c} ${h.r.s} ${h.r.n}')
	println(need(1.5.str()))
	println(need((1 << 40).str()))
	println(need(i64(5).str()))
	println(need(f32(0.1).str()))
	println(need(0xFF.hex()))
	println(need('aB'.to_upper().to_lower()))
	println(need('${1}x'.to_upper()))
	println(need(r'a\b'.to_upper()))
	println(need(`c`.str()))
	println(need(unsafe { c'abc'.vstring() }))
	println(need(['a', 'b'].join('+')))
	println(need([1, 2]!.str()))
	println(need({ 'a': 1 }.str()))
	println(need(error('msg').msg()))
	println(need([?int(1), none].str()))
	println(u64s(u64(1) << 40))
	c := true
	println(need((if c { 1.5 } else { 2.5 }).str()))
	println(need((if c { 'x' } else { 'y' }).to_upper()))
	println(ints((if c { [1] } else { [2] }).clone()))
	println(need((match c { true { 3 } false { 4 } }).str()))
	println(need(fn (n int) int {
		return n * 2
	}(4).str()))
}
