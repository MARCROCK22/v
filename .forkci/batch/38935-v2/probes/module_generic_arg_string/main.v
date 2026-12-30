import ids

type Id = string

fn (i Id) str() string {
	return 'main(' + string(i) + ')'
}

fn main() {
	ids.text_of_arg(Id('a'))
	println('done')
}
