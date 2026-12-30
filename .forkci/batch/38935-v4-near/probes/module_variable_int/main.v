import ids

type Id = int

fn (i Id) str() string {
	return 'main(' + int(i).str() + ')'
}

fn main() {
	ids.show()
	println('done')
}
