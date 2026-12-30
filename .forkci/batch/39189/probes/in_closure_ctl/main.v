import calc

fn main() {
	n := 5
	f := fn [n] () int {
		t := spawn calc.inc(n)
		return t.wait()
	}
	println(f())
}
