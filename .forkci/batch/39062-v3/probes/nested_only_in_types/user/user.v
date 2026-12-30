module user




pub fn text() string {
	s := "${sizeof(Row)} ${Row{}.cells.len} ${Row{}.wide.len}"
	return s
}
