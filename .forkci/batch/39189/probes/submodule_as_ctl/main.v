import deep.calc as tools

fn main() {
	t := spawn tools.inc(1)
	println(t.wait())
}
