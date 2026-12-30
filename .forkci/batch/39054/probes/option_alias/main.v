type Value = int | string
type MaybeValue = ?Value

fn text(v MaybeValue) string {
	if v != none {
		if v is int {
			return 'int ${v}'
		}
	}
	return 'other'
}

fn main() {
	println(text(MaybeValue(Value(7))))
}
