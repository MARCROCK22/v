import other
import value { Color, Id }

fn main() {
	other.touch()
	for k in 0 .. 2 {
		x := if k == 0 { Id(1) } else { Id(2) }
		c := unsafe { if k == 0 { Color(4) } else { Color(3) } }
		println('${x} ${c}')
	}
}
