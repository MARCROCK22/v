import value { Error }

type Any = bool | int | string

fn main() {
	for a in [Any(1), Any('x')] {
		match a {
			int, string {
				e := Error{}
				println(value.ename(e))
			}
			else {}
		}
	}
}
