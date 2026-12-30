struct S {
	a int
}

$for f in S.fields {
	println(f.name)
}
$for s in 'a b'.split(' ') {
	println(s)
}
