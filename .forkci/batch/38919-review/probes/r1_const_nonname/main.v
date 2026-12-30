module main

const text_len = 'abc'.len
const list = [1, 2, 3]
const list_len = list.len
const literal_len = [4, 5].len
const table = [text_len, list_len + 1, literal_len]

fn main() {
	println(text_len)
	println(list_len)
	println(literal_len)
	println(table)
	println(u8(list_len))
}
