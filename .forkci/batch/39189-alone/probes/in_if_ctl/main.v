import calc

fn main() {
	big := true
	t := if big { spawn calc.inc(1) } else { spawn calc.inc(2) }
	println(t.wait())
}
