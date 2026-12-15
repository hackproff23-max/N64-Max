package com.androidemu.n64;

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

    private static boolean zipHasRom(ContentResolver cr, Uri uri) {
        android.os.ParcelFileDescriptor pfd = null;
        java.util.zip.ZipFile zf = null;
        try {
            pfd = cr.openFileDescriptor(uri, "r");
            if (pfd == null) return false;
            zf = new java.util.zip.ZipFile("/proc/self/fd/" + pfd.getFd());
            java.util.Enumeration<? extends java.util.zip.ZipEntry> en = zf.entries();
            while (en.hasMoreElements()) {
                java.util.zip.ZipEntry ze = en.nextElement();
                if (ze.isDirectory()) continue;
                String n = ze.getName().toLowerCase();
                if (n.endsWith(".z64") || n.endsWith(".n64") || n.endsWith(".v64")) return true;
            }
        } catch (Exception e) {
            return false;
        } finally {
            try { if (zf != null) zf.close(); } catch (Exception e) { }
            try { if (pfd != null) pfd.close(); } catch (Exception e) { }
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
                    Uri du = DocumentsContract.buildDocumentUriUsingTree(tree, id);
                    if (name.toLowerCase().endsWith(".zip") && !zipHasRom(cr, du)) continue;
                    Rom r = new Rom();
                    r.name = name;
                    r.uri = du;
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
