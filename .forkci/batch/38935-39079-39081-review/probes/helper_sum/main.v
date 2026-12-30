type Id = int

fn hidden(i Id) string {
	return 'h' + int(i).hex()
}

fn (i Id) str() string {
	return hidden(i)
}

type Val = f64 | Id

fn main() {
	println(Val(Id(10)))
}
