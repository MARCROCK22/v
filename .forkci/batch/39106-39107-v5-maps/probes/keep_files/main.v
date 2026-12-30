const page = $tmpl('text.txt')
const file = $embed_file('text.txt')

fn main() {
	println(page.trim_space())
	println(file.to_string().trim_space())
}
