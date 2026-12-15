import sys
p = "smali/com/androidemu/n64/FileChooser.smali"
s = open(p, encoding="utf-8").read()

old1 = "    if-nez v0, :cond_0\n\n    new-array v0, v1, [Ljava/io/File;"
new1 = '''    if-nez v0, :cond_0

    const-string v2, "Sem acesso a esta pasta (listFiles nulo)"

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    new-array v0, v1, [Ljava/io/File;'''
if old1 not in s: sys.exit("ERRO trecho 1")
s = s.replace(old1, new1, 1)

old2 = ".method public onClick(Landroid/view/View;)V"
new2 = '''.method protected onResume()V
    .locals 1

    invoke-super {p0}, Landroid/app/ListActivity;->onResume()V

    iget-object v0, p0, Lcom/androidemu/n64/FileChooser;->c:Ljava/io/File;

    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lcom/androidemu/n64/FileChooser;->a(Ljava/io/File;)V

    :cond_0
    return-void
.end method

''' + old2
if old2 not in s: sys.exit("ERRO trecho 2")
s = s.replace(old2, new2, 1)
open(p, "w", encoding="utf-8", newline="\n").write(s)
print("OK")
