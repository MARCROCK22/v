import one

fn mark(value string) string {
	return 'main ${value}'
}

a := map[string]one.Item{}
println(a['a'].text)
println(mark('x'))
