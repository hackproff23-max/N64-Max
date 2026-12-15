import sys
p = "tools/javasrc/com/androidemu/n64/RomPicker.java"
s = open(p, encoding="utf-8").read()
old = """                } else if (isRom(name)) {
                    Rom r = new Rom();
                    r.name = name;
                    r.uri = DocumentsContract.buildDocumentUriUsingTree(tree, id);
                    out.add(r);
                }"""
new = """                } else if (isRom(name)) {
                    Uri du = DocumentsContract.buildDocumentUriUsingTree(tree, id);
                    if (name.toLowerCase().endsWith(".zip") && !zipHasRom(cr, du)) continue;
                    Rom r = new Rom();
                    r.name = name;
                    r.uri = du;
                    out.add(r);
                }"""
if old not in s: sys.exit("ERRO: trecho do walk nao encontrado")
s = s.replace(old, new, 1)
method = """    private static boolean zipHasRom(ContentResolver cr, Uri uri) {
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

"""
anchor = "    private static void walk("
if anchor not in s: sys.exit("ERRO: ancora do walk nao encontrada")
s = s.replace(anchor, method + anchor, 1)
open(p, "w", encoding="utf-8", newline="\n").write(s)
print("OK")
