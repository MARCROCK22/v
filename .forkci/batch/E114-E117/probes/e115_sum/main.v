type Value = int | string
type MaybeValue = ?Value

fn show(v MaybeValue) {
	if v != none {
		if v is int {
			println(v)
		}
	}
}

fn main() {
	show(MaybeValue(Value(7)))
}
