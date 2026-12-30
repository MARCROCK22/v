enum Color {
	red
	green
}

type Three = [3]int

struct Mixed {
	color [2]Color = [2]Color{init: .green}
	ratio [2]f64   = [2]f64{init: 0.5}
	bytes [300]u8  = [300]u8{init: 255}
	flags [2]bool  = [2]bool{init: true}
	three Three    = [3]int{init: 8}
	runes [2]rune  = [2]rune{init: `x`}
}

fn main() {
	m := Mixed{}
	println(m.color[1])
	println(m.ratio[1])
	println(m.bytes[299])
	println(m.flags[1])
	println(m.three[2])
	println(m.runes[1])
}
