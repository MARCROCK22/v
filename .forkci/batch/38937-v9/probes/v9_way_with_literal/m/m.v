module m

pub enum Mode {
	off
	on = 4
}

pub type Num = int
pub type Pos2 = [2]int

pub struct Point {
pub:
	x int = 7
}

pub struct Pair {
pub:
	mode  Mode  = Mode.on
	point Point = Point{ x: 9 }
}

pub interface Get {
	get() int
}

pub interface Show {
	str() string
}

pub interface HasX {
	x int
}

pub fn (m Mode) get() int {
	return int(m)
}

pub fn (n Num) get() int {
	return int(n) * 10
}

pub fn (p Pos2) get() int {
	return p[0] + p[1]
}

pub fn (p Point) get() int {
	return p.x
}

pub fn pair() Pair {
	return Pair{}
}

pub fn pair_ref() &Pair {
	return &Pair{}
}

pub fn mode() Mode {
	return Mode.on
}

pub fn use(g Get) int {
	return g.get()
}

pub fn use_ref(g &Get) int {
	return g.get()
}

pub const c_mode = Mode.on
pub const c_num = Num(5)
pub const c_int = 5
pub const c_u8 = u8(6)
pub const c_u16 = u16(7)
pub const c_i64 = i64(8)
pub const c_f64 = 1.5
pub const c_rune = `x`
pub const c_bool = true
pub const c_text = 'abc'
pub const c_point = Point{ x: 8 }
pub const c_pair = Pair{}
pub const c_modes = [Mode.off, Mode.on]
pub const c_points = [Point{ x: 1 }, Point{ x: 2 }]
pub const c_fixed = [Point{ x: 1 }, Point{ x: 3 }]!
pub const c_table = {
	'a': Mode.on
}
pub const c_pos2 = Pos2([1, 2]!)

pub struct Box {
pub:
	n Get = Mode.on
	k Get = c_mode
	f fn () int = fn () int {
		return 1
	}
}
