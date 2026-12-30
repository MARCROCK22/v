import calc

struct Dog {}

fn (d &Dog) name() string {
	return 'dog'
}

fn main() {
	d := &Dog{}
	t := spawn calc.show(d)
	println(t.wait())
}
