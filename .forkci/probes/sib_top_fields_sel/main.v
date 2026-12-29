struct App { a int }
app := App{ a: 3 }
$for f in App.fields { println(app.$(f.name)) }
