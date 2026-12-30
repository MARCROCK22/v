import ids

type Id = int

fn (i Id) str() string {
	return 'main(' + int(i).str() + ')'
}

fn main() {
	ids.text_of_arg(Id(5))
	println('done')
}
