import mid

// These have the names of the types of `mid`, but other fields and methods.
interface Named {
	other() int
}

struct Item {
	text string
}

struct Tag {}

fn (t Tag) name() string {
	return 'tag'
}

fn (t Tag) other() int {
	return 2
}

fn change(mut i mid.Item) {
	i.n++
}

fn main() {
	items := {
		'a': mid.Item{
			n: 3
		}
	}
	list := {
		'b': [Item{'x'}]
	}
	g := mid.G[Item]{
		a:      Item{'y'}
		tag:    Tag{}
		change: change
		items:  items
		list:   list
	}
	mut i := mid.Item{}
	g.change(mut i)
	println('${g.a.text} ${g.tag.name()} ${i.n} ${g.items['a'].n} ${g.list['b'][0].text}')
	println(Named(Tag{}).other())
}
