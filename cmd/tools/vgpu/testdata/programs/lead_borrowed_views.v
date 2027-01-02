fn lines(text string) []string {
	mut list := []string{}
	mut at := 0
	for at < text.len {
		rest := unsafe { tos(text.str + at, text.len - at) }
		next := rest.index_u8(`\n`)
		end := if next >= 0 { at + next } else { text.len }
		list << text[at..end]
		at = end + 1
	}
	return list
}

// The view is also used in other ways, so it has its bytes.
fn words(text string) string {
	rest := unsafe { tos(text.str + 2, text.len - 2) }
	i := rest.index_u8(` `)
	if i < 0 {
		return rest
	}
	return rest[..i] + '|${rest}|' + rest.len.str()
}

fn printed(text string) int {
	rest := unsafe { tos(text.str + 1, 3) }
	println('[${rest}]')
	return rest.index_u8(`d`)
}

fn main() {
	println(lines('one\n\ntwo\nthree'))
	println(lines(''))
	println(lines('x\n'))
	println(words('a bcd ef'))
	println(words('abc'))
	println(printed('abcd'))
	println('abc'.index_u8(`c`))
	println(''.index_u8(`c`))
	println('abcabc'[1..].index_u8(`a`))
	println('a\0b'.index_u8(0))
	view := unsafe { tos(c'hello', 2) }
	println(view.index_u8(`l`))
}
