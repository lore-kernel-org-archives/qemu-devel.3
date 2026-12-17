Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C949E606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 17:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=LlGJ6z+Y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeFVu-0003vF-5r; Thu, 17 Dec 2026 12:44:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeE9M-0003xe-Od; Thu, 17 Dec 2026 11:16:26 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeE98-0007bf-6D; Thu, 17 Dec 2026 11:16:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797522939; bh=IA848TfQnDvEvy7S9tNwpLXFuRwxUDi3GMlW9YF0gpU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=LlGJ6z+YHAVLEhbstSNu2Ik+tlFZrkIcBvzu7zIkBtSg8AZr+4PWbWSFnyRGwxf7Q
 6gQOTb4BkK/O91mjcFFfs0h2EJ0AmOB2WEPTtTzpQzGEkkkf7gQNUmWq3Q2tPz5ZJS
 cVrYD6LOhvR2PeozWeU0U1z0TK7F/21hqlluK42I0/VRcDTDnnSed7UX1SKSKgmb0B
 w1kWlnJ+HlhP7bUeJKWPCyG6ZVux+AUbSDSJeMf82lpuOjH/MlD8olRpAB0Hk1NWQq
 BDhc4Q1gfUzgNBU5hGOE2G6n7C9VeghhFSEMDLoEeRICn5HhZrCFgzSSxWJQqZqMeR
 6+MRcAxP2U//Q==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id E17EC1F0A2B;
 Thu, 17 Dec 2026 18:55:39 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id DEC4A47BD0C;
 Thu, 17 Dec 2026 18:55:39 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id D144CF023E; Thu, 17 Dec 2026 18:55:39 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Julio Faracco <jcfaracco@gmail.com>,
 Kevin Wolf <kwolf@redhat.com>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 12/52] tests/qemu-iotests: cover the dmg LZFSE
 truncated-decode fix
Date: Thu, 17 Dec 2026 18:54:33 +0300
Message-ID: <20261217155527.2551635-12-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-10.0.17-20261217183944@cover.tls.msk.ru>
References: <qemu-stable-10.0.17-20261217183944@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Julio Faracco <jcfaracco@gmail.com>

Add a regression test for the LZFSE truncated-decode heap disclosure.
It builds a minimal DMG (koly trailer, plist, BLKX block, LZFSE data
fork) whose chunk declares two sectors of output while its LZFSE stream
only decodes to one, and checks that reading the chunk now fails with an
Input/output error instead of leaking stale heap bytes.

A valid single-sector DMG is verified first with qemu-io; if the
'dmg-lzfse module is missing' error occurs, the test is skipped. Any
other failure is treated as a regression.

Signed-off-by: Julio Faracco <jcfaracco@gmail.com>
Message-ID: <20261123-dmg-short-decode-v2-v2-2-e1dee5893891@gmail.com>
[kwolf: Fixed up pylint errors]
Reviewed-by: Kevin Wolf <kwolf@redhat.com>
Signed-off-by: Kevin Wolf <kwolf@redhat.com>
(cherry picked from commit c06e442945b8c70b2369d1442fe2f4dc84b20a78)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/tests/qemu-iotests/tests/dmg-lzfse-short b/tests/qemu-iotests/tests/dmg-lzfse-short
new file mode 100755
index 00000000000..691f83f04b1
--- /dev/null
+++ b/tests/qemu-iotests/tests/dmg-lzfse-short
@@ -0,0 +1,141 @@
+#!/usr/bin/env python3
+# group: rw quick
+#
+# Regression test for the dmg LZFSE short-decode heap disclosure.
+#
+# Copyright (C) 2026 Red Hat, Inc.
+#
+# This program is free software; you can redistribute it and/or modify
+# it under the terms of the GNU General Public License as published by
+# the Free Software Foundation; either version 2 of the License, or
+# (at your option) any later version.
+#
+# This program is distributed in the hope that it will be useful,
+# but WITHOUT ANY WARRANTY; without even the implied warranty of
+# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+# GNU General Public License for more details.
+#
+# You should have received a copy of the GNU General Public License
+# along with this program.  If not, see <http://www.gnu.org/licenses/>.
+#
+# A crafted DMG can declare a chunk output size larger than its LZFSE
+# stream actually produces.  dmg_uncompress_lzfse_do() used to accept
+# such a short decode and hand the untouched tail of the (unzeroed)
+# uncompressed chunk buffer to the guest -- a heap disclosure.  Reading
+# such a chunk must now fail with an I/O error instead.
+
+import base64
+import struct
+
+import iotests
+
+ULFO = 0x80000007  # LZFSE compressed block type
+SECTOR = 512
+
+
+def lzfse_uncompressed_stream(payload: bytes) -> bytes:
+    """A valid LZFSE stream: one uncompressed block + end-of-stream marker."""
+    return (b'bvx-' + struct.pack('<I', len(payload))  # uncompressed block
+            + payload
+            + b'bvx$')                                   # end of stream
+
+
+def build_dmg(stream: bytes, decl_sectors: int, total_sectors: int) -> bytes:
+    """
+    Build a minimal DMG with a single LZFSE chunk.  The chunk declares
+    decl_sectors sectors of output; when that exceeds what 'stream'
+    decodes to, the decoded output is truncated.
+    """
+    data_fork = stream
+
+    # BLKX ("mish") block: 204-byte header followed by one 40-byte entry.
+    mish = bytearray(204)
+    struct.pack_into('>I', mish, 0x00, 0x6d697368)        # 'mish' magic
+    struct.pack_into('>I', mish, 0x04, 1)                 # version
+    struct.pack_into('>Q', mish, 0x08, 0)                 # first sector number
+    struct.pack_into('>Q', mish, 0x10, total_sectors)     # sector count
+    struct.pack_into('>Q', mish, 0x18, 0)                 # data fork offset
+
+    entry = bytearray(40)
+    struct.pack_into('>I', entry, 0x00, ULFO)             # entry type
+    struct.pack_into('>Q', entry, 0x08, 0)                # sector number
+    struct.pack_into('>Q', entry, 0x10, decl_sectors)     # sector count
+    struct.pack_into('>Q', entry, 0x18, 0)                # compressed offset
+    struct.pack_into('>Q', entry, 0x20, len(data_fork))   # compressed length
+    mish += entry
+
+    xml = (b'<plist><dict><data>'
+           + base64.b64encode(bytes(mish))
+           + b'</data></dict></plist>')
+
+    buf = bytearray()
+    buf += data_fork
+    xml_off = len(buf)
+    buf += xml
+    koly_off = len(buf)
+
+    # UDIF trailer ("koly" block), 512 bytes, big-endian.
+    koly = bytearray(512)
+    struct.pack_into('>4s', koly, 0x000, b'koly')         # signature
+    struct.pack_into('>I',  koly, 0x004, 4)               # version
+    struct.pack_into('>I',  koly, 0x008, 512)             # header size
+    struct.pack_into('>Q',  koly, 0x018, 0)               # DataForkOffset
+    struct.pack_into('>Q',  koly, 0x020, len(data_fork))  # DataForkLength
+    struct.pack_into('>Q',  koly, 0x028, 0)               # RsrcForkOffset
+    struct.pack_into('>Q',  koly, 0x030, 0)               # RsrcForkLength
+    struct.pack_into('>Q',  koly, 0x0d8, xml_off)         # XMLOffset
+    struct.pack_into('>Q',  koly, 0x0e0, len(xml))        # XMLLength
+    struct.pack_into('>q',  koly, 0x1ec, total_sectors)   # SectorCount
+    buf += koly
+
+    assert koly_off == len(buf) - 512
+    return bytes(buf)
+
+
+def main() -> None:
+    payload = b'\xab' * SECTOR
+
+    with iotests.FilePath('good.dmg') as good_path, \
+         iotests.FilePath('evil.dmg') as evil_path:
+
+        # A well-formed single-sector chunk must be readable.  Skip only
+        # when QEMU was built without the LZFSE module; treat any other
+        # failure as a real regression.
+        good = build_dmg(lzfse_uncompressed_stream(payload),
+                         decl_sectors=1, total_sectors=1)
+        with open(good_path, 'wb') as f:
+            f.write(good)
+
+        res = iotests.qemu_io('-f', 'dmg', '-r', '-c', 'read -P 0xab 0 512',
+                              good_path, check=False)
+        if res.returncode != 0:
+            if 'dmg-lzfse module is missing' in res.stdout:
+                iotests.notrun('LZFSE decompression not available')
+            iotests.log('FAIL: valid LZFSE chunk failed to read')
+            iotests.log(res.stdout)
+            return
+        iotests.log('valid LZFSE chunk reads: ok')
+
+        # Same 512-byte stream, but the chunk claims two sectors (1024 bytes).
+        # The decoded output is truncated and must be rejected with an I/O
+        # error.
+        evil = build_dmg(lzfse_uncompressed_stream(payload),
+                         decl_sectors=2, total_sectors=2)
+        with open(evil_path, 'wb') as f:
+            f.write(evil)
+
+        res = iotests.qemu_io('-f', 'dmg', '-r', '-c', 'read 0 1024',
+                              evil_path, check=False)
+        if res.returncode == 0:
+            iotests.log('FAIL: truncated LZFSE decode was accepted')
+            return
+        if 'Input/output error' not in res.stdout:
+            iotests.log('FAIL: unexpected error reading truncated LZFSE chunk')
+            iotests.log(res.stdout)
+            return
+        iotests.log('truncated LZFSE decode rejected: ok')
+
+
+iotests.script_main(main, supported_fmts=['dmg'],
+                    supported_protocols=['file'],
+                    supported_platforms=['linux'])
diff --git a/tests/qemu-iotests/tests/dmg-lzfse-short.out b/tests/qemu-iotests/tests/dmg-lzfse-short.out
new file mode 100644
index 00000000000..03014a6d28a
--- /dev/null
+++ b/tests/qemu-iotests/tests/dmg-lzfse-short.out
@@ -0,0 +1,2 @@
+valid LZFSE chunk reads: ok
+truncated LZFSE decode rejected: ok
-- 
2.47.3


