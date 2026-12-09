Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F16606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 14:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e/u36+hr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbIu3-00049c-9k; Wed, 09 Dec 2026 09:44:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbIsS-0001Sd-8c
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 09:42:40 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbIsQ-00031r-Kb
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 09:42:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796827358;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=g7ZVm8yjZPQsGz2/uZfDLMuYS8QcyKlqlaQvw/cTr/w=;
 b=e/u36+hre1CLQnM8ba4qYKo/ev8d5PLibu554G8e31oGgLfsOMml7bha3EqsBcauvzCEc8
 OMTPBRHFjy9ackUGeTXheCSoNuCVIBAd9CTjPLdzv1347HG2EajKvR3l8dCE6zlniee0l9
 R6Wz65jF1NHynZqfKgBVjzwfSS7Z9WA=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-28-FjuptdTePLyFZk5v9xKjrA-1; Wed,
 9 Dec 2026 14:42:31 +0000
X-MC-Unique: FjuptdTePLyFZk5v9xKjrA-1
X-Mimecast-MFC-AGG-ID: FjuptdTePLyFZk5v9xKjrA_1796827347
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 8ED6318FC156; Wed,  9 Dec 2026 14:42:27 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id A24DBBA1; Wed,  9 Dec 2026 14:42:26 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 09 Dec 2026 17:58:09 +0400
Subject: [PATCH v4 16/17] tests/gdbstub: check internal features stay
 hidden from GDB
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-query-reg-v4-16-ede1d5c5856c@redhat.com>
References: <20261209-query-reg-v4-0-ede1d5c5856c@redhat.com>
In-Reply-To: <20261209-query-reg-v4-0-ede1d5c5856c@redhat.com>
To: qemu-devel@nongnu.org
Cc: "Dr. David Alan Gilbert" <dave@treblig.org>, 
 =?utf-8?q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Zhao Liu <zhao1.liu@intel.com>, Peter Maydell <peter.maydell@linaro.org>, 
 Chinmay Rath <rathc@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>, 
 Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, Max Filippov <jcmvbkbc@gmail.com>, 
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org, 
 Paolo Bonzini <pbonzini@redhat.com>, Laurent Vivier <laurent@vivier.eu>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Artyom Tarasenko <atar4qemu@gmail.com>, Helge Deller <deller@gmx.de>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Warner Losh <imp@bsdimp.com>, Kyle Evans <kevans@freebsd.org>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=3928;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=7KMfgUdG9ZFJMLCN2r1CPjL5j2/FgxD06EeSwJcFm0s=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGWiZH6GZBIWDqn/moxI92TZHYxR6VKgXEIA1x
 PDDJDmbsbOJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxlomQAKCRDa6OEJdZac
 5ccMD/9e6zqTNz3TvlQjUWiYK2EGYOzZ1xShHZpjbEF8M3mY8cH1j847YY0YZ59fc7/05tOPjzH
 4dxVa00OARiJKrDj+B3PFrg0je435qqmEA3DNPgbIeX1rrdiY7TY0pfOc9gH3XebzkM5F+HGFmz
 3X70vKMQL4AKekqaFUtu5+hqfolePbCY1AV3PXfCe/tCy+Fd8Ot/m7AF3aIlRr8UWN/5/gc+JAx
 pCsvEKaNKPZoVT7I+c2eS/mMiilldrFAtRJFlmmLzNyOzzQ/1v9gPKLqVNA+C1qFetDCYPZZFGr
 6CayLdDiQ5p775gi/rfkiHADU/BHDf4VSM7OwxLxu/w4SF9ic5dH3qHdnO5HlaFD5w+L7d3ryXO
 QrZsixCKRg9CiLbA4H//gbO6vs4m54S9oyzTCIqwNya/zVthP4U2qMFqeX6rMyDR1p6fL/n6QG3
 firrQElMGtl8lJCH2B3EqaF9+gSgnw5ADrTUFaSiWjMDE+321esZnQBaiS6aT4V86wewxe+AqdB
 nxnFS7kfh5sKY9xyYp+kIA9ZoRqX9d2QAAp74nu69+KR9y2jLYsRsg194mnke73jG84Xpp8MY7F
 R/tc6wdyukTjJSOG3YKWjCJ7RCSAyxRCGTH3HcX7lwhx7tg7oysBZHjjuKRLd+UqZwQYwsN+Vvv
 zLqh+qRGNOSwyPQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Features registered with gdb_register_internal_coprocessor() are meant
to be available to HMP but must not appear in the target description
sent to GDB. Add a check to registers.py that loads the internal XML
features and fails if any of their feature or register names show up.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 tests/tcg/multiarch/gdbstub/registers.py | 83 ++++++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)

diff --git a/tests/tcg/multiarch/gdbstub/registers.py b/tests/tcg/multiarch/gdbstub/registers.py
index b3d13cb077f1..f64be58e5bc0 100644
--- a/tests/tcg/multiarch/gdbstub/registers.py
+++ b/tests/tcg/multiarch/gdbstub/registers.py
@@ -8,11 +8,92 @@
 
 import gdb
 import xml.etree.ElementTree as ET
+from pathlib import Path
 from test_gdbstub import main, report
 
 
 initial_vlen = 0
 
+GDB_XML_DIR = Path(__file__).resolve().parents[4] / "gdbstub" / "gdb-xml"
+
+# XML features registered with gdb_register_internal_coprocessor(). Keep this
+# list in sync with the target registrations.
+INTERNAL_XML_FILES = (
+    "i386-system.xml",
+    "m68k-system.xml",
+    "sparc64-system.xml",
+    "riscv-32bit-alias.xml",
+    "riscv-64bit-alias.xml",
+    "riscv-32bit-fpu-alias.xml",
+    "riscv-64bit-fpu-alias.xml",
+)
+
+
+def load_internal_features():
+    """
+    Load the features described by INTERNAL_XML_FILES.
+
+    These are registered with gdb_register_internal_coprocessor() and
+    must never be included in the target description sent to GDB.
+    """
+    features = {}
+
+    for filename in INTERNAL_XML_FILES:
+        xml_file = GDB_XML_DIR / filename
+        try:
+            root = ET.parse(xml_file).getroot()
+        except (ET.ParseError, OSError) as e:
+            report(False, f"failed to parse {xml_file}: {e}")
+            continue
+
+        if root.tag != "feature":
+            report(False, f"{xml_file} does not contain a feature")
+            continue
+
+        features[root.attrib["name"]] = tuple(
+            reg.attrib["name"] for reg in root.findall("reg"))
+
+    return features
+
+
+def check_internal_features_hidden(tree):
+    """
+    Check that internal QEMU features are not present in the target
+    description sent to GDB.
+
+    Also check the internal register names, in case an internal feature
+    was accidentally registered under a different feature name.
+    """
+    internal_features = load_internal_features()
+    if not internal_features:
+        report(False, f"no internal features found in {GDB_XML_DIR}")
+        return
+
+    feature_names = {f.attrib["name"] for f in tree.findall("feature")}
+    reg_names = {r.attrib["name"] for f in tree.findall("feature")
+                 for r in f.findall("reg")}
+    ok = True
+
+    for feature, regs in internal_features.items():
+        if feature in feature_names:
+            report(False, f"internal feature {feature} exposed to GDB")
+            ok = False
+            continue
+
+        # Only check register names on their own architecture, as generic
+        # names such as f0 may be legitimate registers elsewhere.
+        target = feature.split(".")[3]
+        if not any(f".{target}." in name for name in feature_names):
+            continue
+
+        for reg in regs:
+            if reg in reg_names:
+                report(False, f"internal register {reg} exposed to GDB")
+                ok = False
+
+    if ok:
+        report(True, "internal features hidden from GDB")
+
 
 def fetch_xml_regmap():
     """
@@ -37,6 +118,8 @@ def fetch_xml_regmap():
     reg_map = {}
 
     tree = ET.fromstring(xml)
+    check_internal_features_hidden(tree)
+
     for f in tree.findall("feature"):
         name = f.attrib["name"]
         regs = f.findall("reg")

-- 
2.56.1.663.g77904e546de3


