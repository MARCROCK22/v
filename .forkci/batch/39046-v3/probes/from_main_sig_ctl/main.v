import calc

fn own_add_thousand(s string) string {
	return s + s
}

fn main() {
	println(calc.inc(1))
	println(own_add_thousand('a'))
}
