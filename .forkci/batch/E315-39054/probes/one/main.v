type Val = int | string

fn main() {
	o := ?Val(Val(7))
	if o != none {
		if o is int {
			println('int ${o}')
		}
	}
}
