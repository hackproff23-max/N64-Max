import os, sys
def rd(p): return open(p, encoding="utf-8").read()
def wr(p, s):
    os.makedirs(os.path.dirname(p) or ".", exist_ok=True)
    open(p, "w", encoding="utf-8", newline="\n").write(s)
def must(s, old, new, nome):
    if old not in s: sys.exit("ERRO: trecho nao encontrado em " + nome)
    return s.replace(old, new, 1)

JAVA = r'''package com.androidemu.n64;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ContentResolver;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;
import android.provider.DocumentsContract;
import android.view.Menu;
import android.view.MenuItem;
import android.widget.Toast;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

public final class RomPicker {
    private static final int ID_SCAN = 9001;
    private static final int ID_PICK = 9002;
    private static final int REQ_TREE = 9003;
    private static final String PREFS = "RomPicker";
    private static final String KEY_TREE = "tree";
    private static final String[] EXT = {".z64", ".n64", ".v64", ".zip"};

    static final class Rom {
        String name;
        Uri uri;
    }

    private RomPicker() {}

    public static void addMenu(Menu m) {
        m.add(0, ID_SCAN, 0, "Procurar ROMs");
        m.add(0, ID_PICK, 0, "Escolher pasta de ROMs");
    }

    public static boolean onMenu(Activity a, MenuItem item) {
        int id = item.getItemId();
        if (id == ID_PICK) {
            pick(a);
            return true;
        }
        if (id == ID_SCAN) {
            SharedPreferences sp = a.getSharedPreferences(PREFS, 0);
            String s = sp.getString(KEY_TREE, null);
            if (s == null) {
                pick(a);
            } else {
                scan(a, Uri.parse(s));
            }
            return true;
        }
        return false;
    }

    private static void toast(Activity a, String msg) {
        Toast.makeText(a, msg, Toast.LENGTH_LONG).show();
    }

    private static void pick(Activity a) {
        if (Build.VERSION.SDK_INT < 21) {
            toast(a, "Precisa de Android 5.0 ou mais novo");
            return;
        }
        Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT_TREE);
        i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION
                | Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION
                | Intent.FLAG_GRANT_PREFIX_URI_PERMISSION);
        try {
            a.startActivityForResult(i, REQ_TREE);
        } catch (Exception e) {
            toast(a, "Nao foi possivel abrir o seletor de pastas");
        }
    }

    public static void onResult(Activity a, int req, int res, Intent data) {
        if (req != REQ_TREE || res != Activity.RESULT_OK || data == null) return;
        Uri tree = data.getData();
        if (tree == null) return;
        try {
            a.getContentResolver().takePersistableUriPermission(tree, Intent.FLAG_GRANT_READ_URI_PERMISSION);
        } catch (Exception e) {
            // segue mesmo assim nesta sessao
        }
        a.getSharedPreferences(PREFS, 0).edit().putString(KEY_TREE, tree.toString()).commit();
        scan(a, tree);
    }

    private static void scan(final Activity a, final Uri tree) {
        toast(a, "Procurando ROMs...");
        new Thread(new Runnable() {
            public void run() {
                final List<Rom> found = new ArrayList<Rom>();
                try {
                    String rootId = DocumentsContract.getTreeDocumentId(tree);
                    walk(a.getContentResolver(), tree, rootId, found, 0);
                } catch (Exception e) {
                    // lista parcial
                }
                a.runOnUiThread(new Runnable() {
                    public void run() {
                        show(a, found);
                    }
                });
            }
        }).start();
    }

    private static boolean isRom(String name) {
        String n = name.toLowerCase();
        for (int i = 0; i < EXT.length; i++) {
            if (n.endsWith(EXT[i])) return true;
        }
        return false;
    }

    private static void walk(ContentResolver cr, Uri tree, String docId, List<Rom> out, int depth) {
        if (depth > 8 || out.size() > 500) return;
        List<String> dirs = new ArrayList<String>();
        Cursor c = null;
        try {
            Uri children = DocumentsContract.buildChildDocumentsUriUsingTree(tree, docId);
            c = cr.query(children, new String[] {
                    DocumentsContract.Document.COLUMN_DOCUMENT_ID,
                    DocumentsContract.Document.COLUMN_DISPLAY_NAME,
                    DocumentsContract.Document.COLUMN_MIME_TYPE }, null, null, null);
            if (c == null) return;
            while (c.moveToNext()) {
                String id = c.getString(0);
                String name = c.getString(1);
                String mime = c.getString(2);
                if (name == null || id == null) continue;
                if (DocumentsContract.Document.MIME_TYPE_DIR.equals(mime)) {
                    if (!name.startsWith(".")) dirs.add(id);
                } else if (isRom(name)) {
                    Rom r = new Rom();
                    r.name = name;
                    r.uri = DocumentsContract.buildDocumentUriUsingTree(tree, id);
                    out.add(r);
                }
            }
        } catch (Exception e) {
            // ignora pasta ilegivel
        } finally {
            if (c != null) c.close();
        }
        for (int i = 0; i < dirs.size(); i++) {
            walk(cr, tree, dirs.get(i), out, depth + 1);
        }
    }

    private static void show(final Activity a, final List<Rom> roms) {
        if (roms.isEmpty()) {
            toast(a, "Nenhuma ROM encontrada. Use 'Escolher pasta de ROMs' e escolha a pasta dos jogos.");
            return;
        }
        Collections.sort(roms, new Comparator<Rom>() {
            public int compare(Rom x, Rom y) {
                return x.name.compareToIgnoreCase(y.name);
            }
        });
        String[] names = new String[roms.size()];
        for (int i = 0; i < names.length; i++) names[i] = roms.get(i).name;
        new AlertDialog.Builder(a)
                .setTitle("ROMs (" + names.length + ")")
                .setItems(names, new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int which) {
                        launch(a, roms.get(which));
                    }
                })
                .setNegativeButton(android.R.string.cancel, null)
                .show();
    }

    private static String safeName(String s) {
        return s.replaceAll("[^A-Za-z0-9._-]", "_");
    }

    private static void launch(final Activity a, final Rom r) {
        toast(a, "Preparando " + r.name);
        new Thread(new Runnable() {
            public void run() {
                File dir = new File(a.getCacheDir(), "roms");
                if (!dir.exists()) dir.mkdirs();
                File[] old = dir.listFiles();
                if (old != null) {
                    for (int i = 0; i < old.length; i++) old[i].delete();
                }
                final File out = new File(dir, safeName(r.name));
                InputStream in = null;
                OutputStream os = null;
                boolean ok = false;
                try {
                    in = a.getContentResolver().openInputStream(r.uri);
                    os = new FileOutputStream(out);
                    byte[] buf = new byte[65536];
                    int n;
                    while ((n = in.read(buf)) != -1) {
                        os.write(buf, 0, n);
                    }
                    ok = true;
                } catch (Exception e) {
                    ok = false;
                } finally {
                    try { if (in != null) in.close(); } catch (Exception e) { }
                    try { if (os != null) os.close(); } catch (Exception e) { }
                }
                final boolean fok = ok;
                a.runOnUiThread(new Runnable() {
                    public void run() {
                        if (!fok) {
                            toast(a, "Falha ao ler a ROM");
                            return;
                        }
                        Intent i = new Intent(Intent.ACTION_VIEW, Uri.fromFile(out));
                        i.setClassName(a, "com.androidemu.n64.EmulatorActivity");
                        a.startActivity(i);
                    }
                });
            }
        }).start();
    }
}
'''
wr("tools/javasrc/com/androidemu/n64/RomPicker.java", JAVA)

# workflow: compila o Java e injeta como classes2.dex antes de assinar
w = rd(".github/workflows/build.yml")
if "RomPicker" not in w:
    STEP = '''      - name: Compilar RomPicker (Java para dex)
        run: |
          ANDROID_JAR=$(ls $ANDROID_HOME/platforms/*/android.jar | sort -V | tail -1)
          BT=$(ls -d $ANDROID_HOME/build-tools/* | sort -V | tail -1)
          mkdir -p jbuild/classes
          javac --release 8 -cp "$ANDROID_JAR" -d jbuild/classes tools/javasrc/com/androidemu/n64/RomPicker.java
          "$BT/d8" --min-api 21 --lib "$ANDROID_JAR" --output jbuild $(find jbuild/classes -name '*.class')
          mv jbuild/classes.dex jbuild/classes2.dex
          (cd jbuild && zip -q ../N64oid_unsigned.apk classes2.dex)

'''
    w = must(w, "      - name: Assinar APK", STEP + "      - name: Assinar APK", "build.yml")
    wr(".github/workflows/build.yml", w)

# MainActivity: menu, clique e resultado do seletor
p = "smali/com/androidemu/n64/MainActivity.smali"
s = rd(p)
if "RomPicker" not in s:
    s = must(s, "->onCreateOptionsMenu(Landroid/view/Menu;)Z\n\n    iget-boolean v0, p0, Lcom/androidemu/n64/MainActivity;->c:Z",
        "->onCreateOptionsMenu(Landroid/view/Menu;)Z\n\n    invoke-static {p1}, Lcom/androidemu/n64/RomPicker;->addMenu(Landroid/view/Menu;)V\n\n    iget-boolean v0, p0, Lcom/androidemu/n64/MainActivity;->c:Z", "MainActivity menu")
    s = must(s, ".method public onOptionsItemSelected(Landroid/view/MenuItem;)Z\n    .locals 2\n\n",
        ".method public onOptionsItemSelected(Landroid/view/MenuItem;)Z\n    .locals 2\n\n"
        "    invoke-static {p0, p1}, Lcom/androidemu/n64/RomPicker;->onMenu(Landroid/app/Activity;Landroid/view/MenuItem;)Z\n\n"
        "    move-result v0\n\n    if-eqz v0, :cond_romp\n\n    const/4 v0, 0x1\n\n    return v0\n\n    :cond_romp\n", "MainActivity item")
    s = must(s, ".method protected onCreate(Landroid/os/Bundle;)V",
        ".method protected onActivityResult(IILandroid/content/Intent;)V\n    .locals 0\n\n"
        "    invoke-super {p0, p1, p2, p3}, Lcom/androidemu/n64/FileChooser;->onActivityResult(IILandroid/content/Intent;)V\n\n"
        "    invoke-static {p0, p1, p2, p3}, Lcom/androidemu/n64/RomPicker;->onResult(Landroid/app/Activity;IILandroid/content/Intent;)V\n\n"
        "    return-void\n.end method\n\n.method protected onCreate(Landroid/os/Bundle;)V", "MainActivity result")
    wr(p, s)

# aviso do navegador antigo aponta para o novo caminho
p = "smali/com/androidemu/n64/FileChooser.smali"
s = rd(p)
s = s.replace("Sem acesso a esta pasta (listFiles nulo)", "Sem acesso. Toque nos 3 pontinhos e em Procurar ROMs")
wr(p, s)
print("OK")
