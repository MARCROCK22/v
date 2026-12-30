fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

fn main() {
	ch := chan Item{}
	t := spawn fn (ch chan Item) {
		ch <- Item{
			text: 'sent'
		}
		ch.close()
	}(ch)
	for {
		item := <-ch or { break }
		println(item.text)
	}
	t.wait()
}
