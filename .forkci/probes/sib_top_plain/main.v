struct App { a int }
fn helper(s string) { println('h ${s}') }
$for f in App.fields { helper(f.name) }
