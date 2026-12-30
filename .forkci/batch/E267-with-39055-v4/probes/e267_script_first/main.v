const words = ['first', 'last']

struct Item {
	text string = words.first()
}

items := map[string]Item{}
println(items['a'].text)
