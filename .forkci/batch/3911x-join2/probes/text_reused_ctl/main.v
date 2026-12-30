struct Own {
	name string = 'a'
}

fn main() {
	o := Own{}
	s := Own{ ...o }.name
	println('${s.len + 2}${s}')
}
