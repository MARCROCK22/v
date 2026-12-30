module shapes

pub enum Color {
	red
	green
}

type Three = [3]int

pub struct Mixed {
pub:
	color [2]Color = [2]Color{init: .green}
	ratio [2]f64   = [2]f64{init: 0.5}
	bytes [300]u8  = [300]u8{init: 255}
	flags [2]bool  = [2]bool{init: true}
	three Three    = [3]int{init: 8}
	runes [2]rune  = [2]rune{init: `x`}
}
