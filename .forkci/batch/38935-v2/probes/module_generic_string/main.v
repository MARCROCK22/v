import ids

type Id = string

fn (i Id) str() string {
	return 'main(' + string(i) + ')'
}

fn main() {
	ids.text_of(Id('a'))
	println('done')
}
