type Id = int

fn hidden(i Id) string {
	return 'h' + int(i).hex()
}

fn (i Id) str() string {
	return hidden(i)
}

fn by() map[string]Id {
	return {
		'k': Id(10)
	}
}

fn main() {
	println(by())
}
