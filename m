Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A98606A689
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SrnEiSex
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xavsD-0004tQ-D5; Tue, 08 Dec 2026 09:08:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xavsB-0004t8-2J
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:08:51 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xavs8-0002Pl-4K
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:08:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796738928;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=UYMELoeRWB3rrK38x3IlrZTA2mxu4Kd7ytzUwC2byHY=;
 b=SrnEiSexFwzDUkXCMyecylDXLY69hFOmQk0D9EECEyO593TR8R+1nQBUv1Gw+qYFPLFOAp
 PUVnBrAJhQX59woB803McXy/R+wL0qS6UCP+oxKvDFEzPKMmEl8zsx0tjCUhWcKiCUM+6B
 O+WFZuOFsbymbPjAX+hoa2I4/TWN2qg=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-378-rUGm0ih7MIuy5ybgo8QoiQ-1; Tue,
 8 Dec 2026 14:08:39 +0000
X-MC-Unique: rUGm0ih7MIuy5ybgo8QoiQ-1
X-Mimecast-MFC-AGG-ID: rUGm0ih7MIuy5ybgo8QoiQ_1796738918
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 87BA1190EFEA
 for <qemu-devel@nongnu.org>; Tue,  8 Dec 2026 14:08:38 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 8AE9319560BB
 for <qemu-devel@nongnu.org>; Tue,  8 Dec 2026 14:08:35 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: qemu-devel@nongnu.org
Subject: [PATCH] tests/tcg: i386: replace x86.csv with insn.json from
 x86-64.net
Date: Tue,  8 Dec 2026 15:08:29 +0100
Message-ID: <20261208140829.27710-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a more complete source that covers also recent extensions to AVX512,
and is therefore more extensible.

The main difference is that it reports register and memory forms separately,
so the argument classes become much simpler.  The output is more or less the
same, except that some r/m forms were generated twice with different operands:

   VMOVSS DWORD PTR 32[rdx],xmm10
   VMOVSS DWORD PTR 32[rdx],xmm11
   ...
   VMOVSS xmm10,DWORD PTR 32[rdx]
   VMOVSS xmm9,DWORD PTR 32[rdx]

and now only the first and last are generated.

Also, unlike the previous version all instructions are included, not just
those with xmm/ymm operands.

Therefore, fences or VZERO* are excluded by hand but some extra coverage
is introduced, for example memory-source variants of CVT(T)PS2PI,
and CVT(T)Sx2Sx.

Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
        Leaving out x86.csv and insn.json to make the patch reviewable.

 tests/tcg/i386/README        |    4 +-
 tests/tcg/i386/insn.json     |    1 +
 tests/tcg/i386/test-avx.py   |  152 +-
 tests/tcg/i386/test-mmx.py   |  115 +-
 tests/tcg/i386/x86.csv       | 4658 ------------------------------------------
 tests/tcg/x86_64/meson.build |   11 +-
 6 files changed, 99 insertions(+), 4842 deletions(-)

diff --git a/tests/tcg/i386/README b/tests/tcg/i386/README
index 403d10dad8f..0fb804b4971 100644
--- a/tests/tcg/i386/README
+++ b/tests/tcg/i386/README
@@ -21,8 +21,8 @@ test-avx
 This program executes most SSE/AVX instructions and generates a text output,
 for comparison with the output obtained with a real CPU or another emulator.
 
-test-avx.h is generate from x86.csv by test-avx.py
-x86.csv comes from https://github.com/quasilyte/avx512test
+test-avx.h is generate from insn.json by test-avx.py
+insn.json comes from https://x86-64.net/insn/
 
 linux-test
 ----------
diff --git a/tests/tcg/i386/test-avx.py b/tests/tcg/i386/test-avx.py
index 6063fb2d11d..f8393791ba3 100755
--- a/tests/tcg/i386/test-avx.py
+++ b/tests/tcg/i386/test-avx.py
@@ -1,19 +1,22 @@
 #! /usr/bin/env python3
 
-# Generate test-avx.h from x86.csv
+# Generate test-avx.h from insn.json
 
-import csv
+import json
+import re
 import sys
 from fnmatch import fnmatch
 
+# ISA sets (as named in insn.json) to generate tests for.
 archs = [
-    "SSE", "SSE2", "SSE3", "SSSE3", "SSE4_1", "SSE4_2",
-    "AES", "AVX", "AVX2", "AES+AVX", "VAES+AVX",
+    "SSE", "SSE2", "SSE2MMX", "SSE3", "SSSE3", "SSSE3MMX", "SSE4", "SSE42",
+    "AES", "AVX", "AVX2", "AVX2GATHER", "AVXAES", "VAES",
     "F16C", "FMA", "SHA",
 ]
 
-ignore = set(["FISTTP",
-    "LDMXCSR", "VLDMXCSR", "STMXCSR", "VSTMXCSR"])
+ignore = set(["FISTTP", "LFENCE", "MFENCE", "SFENCE",
+    "LDMXCSR", "VLDMXCSR", "STMXCSR", "VSTMXCSR",
+    "VZEROALL", "VZEROUPPER"])
 
 imask = {
     'vBLENDPD': 0xff,
@@ -50,6 +53,7 @@
     'VEXTRACT[FI]128': 0x01,
     'VINSERT[FI]128': 0x01,
     'VPBLENDD': 0xff,
+    'VPCLMULQDQ': 0x11,
     'VPERM2[FI]128': 0xbb,
     'VPERMPD': 0xff,
     'VPERMQ': 0xff,
@@ -57,11 +61,6 @@
     'VPERMILPD': 0x0f,
     }
 
-def strip_comments(x):
-    for l in x:
-        if l != '' and l[0] != '#':
-            yield l
-
 def reg_w(w):
     if w == 8:
         return 'al'
@@ -92,26 +91,12 @@ def mem_w(w):
     return t + " PTR 32[rdx]"
 
 class XMMArg():
-    isxmm = True
-    def __init__(self, reg, mw):
-        if mw not in [0, 8, 16, 32, 64, 128, 256]:
-            raise Exception("Bad /m width: %s" % w)
+    def __init__(self, reg):
         self.reg = reg
-        self.mw = mw
-        self.ismem = mw != 0
     def regstr(self, n):
-        if n < 0:
-            return mem_w(self.mw)
-        else:
-            return "%smm%d" % (self.reg, n)
+        return "%smm%d" % (self.reg, n)
 
 class MMArg():
-    isxmm = True
-    def __init__(self, mw):
-        if mw not in [0, 32, 64]:
-            raise Exception("Bad mem width: %s" % mw)
-        self.mw = mw
-        self.ismem = mw != 0
     def regstr(self, n):
         return "mm%d" % (n & 7)
 
@@ -121,8 +106,6 @@ def match(op, pattern):
     return fnmatch(op, pattern)
 
 class ArgVSIB():
-    isxmm = True
-    ismem = False
     def __init__(self, reg, w):
         if w not in [32, 64]:
             raise Exception("Bad vsib width: %s" % w)
@@ -133,8 +116,6 @@ def regstr(self, n):
         return "[rsi + %s * %d]" % (reg, 1 << (n & 3))
 
 class ArgImm8u():
-    isxmm = False
-    ismem = False
     def __init__(self, op):
         for k, v in imask.items():
             if match(op, k):
@@ -151,25 +132,15 @@ def vals(self):
                 n += (n & ~mask)
             yield n
 
-class ArgRM():
-    isxmm = False
-    def __init__(self, rw, mw):
+class ArgR():
+    def __init__(self, rw):
         if rw not in [8, 16, 32, 64]:
-            raise Exception("Bad r/w width: %s" % w)
-        if mw not in [0, 8, 16, 32, 64]:
-            raise Exception("Bad r/w width: %s" % w)
+            raise Exception("Bad r width: %s" % rw)
         self.rw = rw
-        self.mw = mw
-        self.ismem = mw != 0
     def regstr(self, n):
-        if n < 0:
-            return mem_w(self.mw)
-        else:
-            return reg_w(self.rw)
+        return reg_w(self.rw)
 
 class ArgMem():
-    isxmm = False
-    ismem = True
     def __init__(self, w):
         if w not in [8, 16, 32, 64, 128, 256]:
             raise Exception("Bad mem width: %s" % w)
@@ -181,45 +152,20 @@ class SkipInstruction(Exception):
     pass
 
 def ArgGenerator(arg, op):
-    if arg[:3] == 'xmm' or arg[:3] == "ymm":
-        if "/" in arg:
-            r, m = arg.split('/')
-            if (m[0] != 'm'):
-                raise Exception("Expected /m: %s", arg)
-            return XMMArg(arg[0], int(m[1:]));
-        else:
-            return XMMArg(arg[0], 0);
-    elif arg[:2] == 'mm':
-        if "/" in arg:
-            r, m = arg.split('/')
-            if (m[0] != 'm'):
-                raise Exception("Expected /m: %s", arg)
-            return MMArg(int(m[1:]));
-        else:
-            return MMArg(0);
-    elif arg[:4] == 'imm8':
-        return ArgImm8u(op);
-    elif arg == '<XMM0>':
-        return None
-    elif arg[0] == 'r':
-        if '/m' in arg:
-            r, m = arg.split('/')
-            if (m[0] != 'm'):
-                raise Exception("Expected /m: %s", arg)
-            mw = int(m[1:])
-            if r == 'r':
-                rw = mw
-            else:
-                rw = int(r[1:])
-            return ArgRM(rw, mw)
-
-        return ArgRM(int(arg[1:]), 0);
-    elif arg[0] == 'm':
+    if arg == 'xmm' or arg == 'ymm':
+        return XMMArg(arg[0])
+    elif arg == 'mm':
+        return MMArg()
+    elif arg == 'imm8':
+        return ArgImm8u(op)
+    elif re.fullmatch(r'r(8|16|32|64)', arg):
+        return ArgR(int(arg[1:]))
+    elif re.fullmatch(r'm(8|16|32|64|128|256)', arg):
         return ArgMem(int(arg[1:]))
     elif arg[:2] == 'vm':
         return ArgVSIB(arg[-1], int(arg[2:-1]))
     else:
-        raise Exception("Unrecognised arg: %s", arg)
+        raise SkipInstruction
 
 class InsnGenerator:
     def __init__(self, op, args):
@@ -236,15 +182,18 @@ def __init__(self, op, args):
 
         try:
             self.args = list(ArgGenerator(a, op) for a in args)
-            if not any((x.isxmm for x in self.args)):
-                raise SkipInstruction
-            if len(self.args) > 0 and self.args[-1] is None:
-                self.args = self.args[:-1]
         except SkipInstruction:
             raise
         except Exception as e:
             raise Exception("Bad arg %s: %s" % (op, e))
 
+        # Instructions that only use MMX registers, with or without a memory
+        # operand, are tested by test-mmx.
+        hasmm = any(isinstance(a, MMArg) for a in self.args)
+        hasxmm = any(isinstance(a, (XMMArg, ArgVSIB)) for a in self.args)
+        if hasmm and not hasxmm:
+            raise SkipInstruction
+
     def gen(self):
         regs = (10, 11, 12)
         dest = 9
@@ -260,7 +209,7 @@ def gen(self):
             immarg = None
         memarg = -1
         for n, arg in enumerate(self.args):
-            if arg.ismem:
+            if isinstance(arg, ArgMem):
                 memarg = n
 
         if (self.op.startswith("VGATHER") or self.op.startswith("VPGATHER")):
@@ -332,6 +281,13 @@ def gen(self):
         else:
             raise Exception("Too many regs: %s(%d)" % (self.op, nreg))
 
+        # A -1 in a regset entry marks the slot of the memory operand.  If such an
+        # entry exists, register-only variants are generated separately from
+        # the entry of the 'forms' array which has register operands only;
+        # discard them here.
+        if any(-1 in regv for regv in regset):
+            regset = [regv for regv in regset if -1 in regv]
+
         for regv in regset:
             argstr = []
             for i in range(nreg):
@@ -343,34 +299,30 @@ def gen(self):
                 for immval in immarg.vals():
                     yield self.op + ' ' + ','.join(argstr) + ',' + str(immval)
 
-def split0(s):
-    if s == '':
-        return []
-    return s.split(',')
-
 def main():
     n = 0
     if len(sys.argv) != 3:
-        print("Usage: test-avx.py x86.csv test-avx.h")
+        print("Usage: test-avx.py insn.json test-avx.h")
         exit(1)
-    csvfile = open(sys.argv[1], 'r', newline='')
+    with open(sys.argv[1], 'r') as f:
+        mnemonics = json.load(f)['mnemonics']
     with open(sys.argv[2], "w") as outf:
         outf.write("// Generated by test-avx.py. Do not edit.\n")
-        for row in csv.reader(strip_comments(csvfile)):
-            insn = row[0].replace(',', '').split()
-            if insn[0] in ignore:
-                continue
-            cpuid = row[6]
-            if cpuid in archs:
+        for m in mnemonics:
+            for form in m['forms']:
+                if form['isa_set'] not in archs or form['space'] not in ('legacy', 'vex'):
+                    continue
+                insn = form['syntax'].split()[0]
+                if insn in ignore:
+                    continue
                 try:
-                    g = InsnGenerator(insn[0], insn[1:])
+                    g = InsnGenerator(insn, [o[0] for o in form['operands']])
                     for insn in g.gen():
                         outf.write('TEST(%d, "%s", %s)\n' % (n, insn, g.optype))
                         n += 1
                 except SkipInstruction:
                     pass
         outf.write("#undef TEST\n")
-        csvfile.close()
 
 if __name__ == "__main__":
     main()
diff --git a/tests/tcg/i386/test-mmx.py b/tests/tcg/i386/test-mmx.py
index 392315e1769..c8556be5951 100755
--- a/tests/tcg/i386/test-mmx.py
+++ b/tests/tcg/i386/test-mmx.py
@@ -1,12 +1,13 @@
 #! /usr/bin/env python3
 
-# Generate test-avx.h from x86.csv
+# Generate test-mmx.h from insn.json
 
-import csv
+import json
+import re
 import sys
 from fnmatch import fnmatch
 
-ignore = set(["EMMS", "FEMMS", "FISTTP",
+ignore = set(["EMMS", "FEMMS", FISTTP", "LFENCE", "MFENCE", "SFENCE",
     "LDMXCSR", "VLDMXCSR", "STMXCSR", "VSTMXCSR"])
 
 imask = {
@@ -24,11 +25,6 @@
     'PS[LR][AL][WDQ]': 0x3f,
 }
 
-def strip_comments(x):
-    for l in x:
-        if l != '' and l[0] != '#':
-            yield l
-
 def reg_w(w):
     if w == 8:
         return 'al'
@@ -55,25 +51,13 @@ def mem_w(w):
     return t + " PTR 32[rdx]"
 
 class MMArg():
-    isxmm = True
-
-    def __init__(self, mw):
-        if mw not in [0, 32, 64]:
-            raise Exception("Bad /m width: %s" % w)
-        self.mw = mw
-        self.ismem = mw != 0
     def regstr(self, n):
-        if n < 0:
-            return mem_w(self.mw)
-        else:
-            return "mm%d" % (n, )
+        return "mm%d" % (n, )
 
 def match(op, pattern):
     return fnmatch(op, pattern)
 
 class ArgImm8u():
-    isxmm = False
-    ismem = False
     def __init__(self, op):
         for k, v in imask.items():
             if match(op, k):
@@ -90,25 +74,15 @@ def vals(self):
                 n += (n & ~mask)
             yield n
 
-class ArgRM():
-    isxmm = False
-    def __init__(self, rw, mw):
+class ArgR():
+    def __init__(self, rw):
         if rw not in [8, 16, 32, 64]:
-            raise Exception("Bad r/w width: %s" % w)
-        if mw not in [0, 8, 16, 32, 64]:
-            raise Exception("Bad r/w width: %s" % w)
+            raise Exception("Bad r width: %s" % rw)
         self.rw = rw
-        self.mw = mw
-        self.ismem = mw != 0
     def regstr(self, n):
-        if n < 0:
-            return mem_w(self.mw)
-        else:
-            return reg_w(self.rw)
+        return reg_w(self.rw)
 
 class ArgMem():
-    isxmm = False
-    ismem = True
     def __init__(self, w):
         if w not in [8, 16, 32, 64, 128, 256]:
             raise Exception("Bad mem width: %s" % w)
@@ -120,30 +94,13 @@ class SkipInstruction(Exception):
     pass
 
 def ArgGenerator(arg, op):
-    if arg[:2] == 'mm':
-        if "/" in arg:
-            r, m = arg.split('/')
-            if (m[0] != 'm'):
-                raise Exception("Expected /m: %s", arg)
-            return MMArg(int(m[1:]));
-        else:
-            return MMArg(0);
-    elif arg[:4] == 'imm8':
-        return ArgImm8u(op);
-    elif arg[0] == 'r':
-        if '/m' in arg:
-            r, m = arg.split('/')
-            if (m[0] != 'm'):
-                raise Exception("Expected /m: %s", arg)
-            mw = int(m[1:])
-            if r == 'r':
-                rw = mw
-            else:
-                rw = int(r[1:])
-            return ArgRM(rw, mw)
-
-        return ArgRM(int(arg[1:]), 0);
-    elif arg[0] == 'm':
+    if arg == 'mm':
+        return MMArg()
+    elif arg == 'imm8':
+        return ArgImm8u(op)
+    elif re.fullmatch(r'r(8|16|32|64)', arg):
+        return ArgR(int(arg[1:]))
+    elif re.fullmatch(r'm(8|16|32|64)', arg):
         return ArgMem(int(arg[1:]))
     else:
         raise SkipInstruction
@@ -158,8 +115,6 @@ def __init__(self, op, args):
 
         try:
             self.args = list(ArgGenerator(a, op) for a in args)
-            if len(self.args) > 0 and self.args[-1] is None:
-                self.args = self.args[:-1]
         except SkipInstruction:
             raise
         except Exception as e:
@@ -180,7 +135,7 @@ def gen(self):
             immarg = None
         memarg = -1
         for n, arg in enumerate(self.args):
-            if arg.ismem:
+            if isinstance(arg, ArgMem):
                 memarg = n
 
         if nreg == 1:
@@ -199,6 +154,16 @@ def gen(self):
         else:
             raise Exception("Too many regs: %s(%d)" % (self.op, nreg))
 
+        # A -1 in a regset entry marks the slot of the memory operand.  If such an
+        # entry exists, register-only variants are generated separately from
+        # another entry of the 'forms' array, which has register operands only;
+        # discard them here.
+        if any(-1 in regv for regv in regset):
+            regset = [regv for regv in regset if -1 in regv]
+
+        # Generate one instruction for each register assignment.  The
+        # immediate operand, if any, is not part of the assignment, so each
+        # one is repeated for every immediate value to test.
         for regv in regset:
             argstr = []
             for i in range(nreg):
@@ -210,35 +175,31 @@ def gen(self):
                 for immval in immarg.vals():
                     yield self.op + ' ' + ','.join(argstr) + ',' + str(immval)
 
-def split0(s):
-    if s == '':
-        return []
-    return s.split(',')
-
 def main():
     n = 0
     if len(sys.argv) <= 3:
-        print("Usage: test-mmx.py x86.csv test-mmx.h CPUID...")
+        print("Usage: test-mmx.py insn.json test-mmx.h ISA-SET...")
         exit(1)
-    csvfile = open(sys.argv[1], 'r', newline='')
+    with open(sys.argv[1], 'r') as f:
+        mnemonics = json.load(f)['mnemonics']
     archs = sys.argv[3:]
     with open(sys.argv[2], "w") as outf:
         outf.write("// Generated by test-mmx.py. Do not edit.\n")
-        for row in csv.reader(strip_comments(csvfile)):
-            insn = row[0].replace(',', '').split()
-            if insn[0] in ignore:
-                continue
-            cpuid = row[6]
-            if cpuid in archs:
+        for m in mnemonics:
+            for form in m['forms']:
+                if form['isa_set'] not in archs or form['space'] != 'legacy':
+                    continue
+                insn = form['syntax'].split()[0]
+                if insn in ignore:
+                    continue
                 try:
-                    g = InsnGenerator(insn[0], insn[1:])
+                    g = InsnGenerator(insn, [o[0] for o in form['operands']])
                     for insn in g.gen():
                         outf.write('TEST(%d, "%s", %s)\n' % (n, insn, g.optype))
                         n += 1
                 except SkipInstruction:
                     pass
         outf.write("#undef TEST\n")
-        csvfile.close()
 
 if __name__ == "__main__":
     main()


