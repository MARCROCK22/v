type Inner = int | string
type Outer = Inner | bool

const value = Outer(Inner('abc'))

fn main() {
	if value is Inner {
		if value is string {
			println(value.len)
		}
	}
}
