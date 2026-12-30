import net.html
import lib.one

fn main() {
	doc := html.parse("<p>text</p>")
	tags := doc.get_tags(name: "p")
	escaped := one.escape("<b>")
	println("${tags[0].text()} ${escaped}")
}
