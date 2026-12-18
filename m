Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89BDC606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 07:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYAl4++T
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeSir-00019a-J0; Fri, 18 Dec 2026 02:49:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xeSin-00019O-7A
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 02:49:45 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xeSil-0001Ra-Jo
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 02:49:44 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f0213202fdso7916335ad.3
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 23:49:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797580182; x=1798184982; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=jaV+NhBM0HhRMGQHs2LdtbVI418xT01UqVS/xSPKfEg=;
 b=PYAl4++T1DI4QO6QanoLg10dawQKZLrG5U/Gk5dtpIaKy6PiHIKf9Lf5MNUslqLG64
 yUBYb4ks/Ph5Sii2yipjyM7Rrp8A0rbHcbhwjgDz3PSICZ0Pr48i/EMH7mSofjWtBbc3
 m9X+aGnfHc6xegZQhBs3pcD6q0pfRSgoLytCsdgp0brmnOpZbjLKOoy7sgBvG5sLgOzR
 k0vaGVENN3kQtvqZLWQtVU5oV/zqWdSW10QYDMK48h83WAKo0e3LACLa8L4I76No0c/7
 glvMKb7485IbyrhebVXR1Q8ho3yb1LXfv7fvYyccw54lWcDExRJLakCEB8489Ld+Ew6c
 +jng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797580182; x=1798184982;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=jaV+NhBM0HhRMGQHs2LdtbVI418xT01UqVS/xSPKfEg=;
 b=eyC4s0nVZxMWTImyw94H+O4oCvh/ojb71kjZJ0QgEDb5GFCYMF3T7AHDNhnQI0+sIO
 EiWyY74fO2HFqU5qMRepef5FZxzrpDOyYcafkdeZWxjfOyOuv6fErbeSK7p54GojBhpC
 CDPsMqHi3n6p7lDiKMNW2o31bWihFadKltrjQ2/0fo67L+nKzg00W28tpWNl5c4RwKK4
 OMYe9fJD5e3n0eVjtkWb2wC/dFmmtPMX3JJN8YrEjBX8TCJXB9KZzvETHV9jD3CmwTBh
 eet6m8uVgEzwmWJ+2hbsrRTdLOM0kKqASipP1S4CNBTRgDncuCuNgLCdstV7tjJoqvQB
 5fWw==
X-Gm-Message-State: AB4q+uFMlhUAq5fhTrCTP5tNs+l8r7kOiwXUPmm0RdzeUwFY8ZnDRqVt
 Yih6p0IaYNBSUbZmSgGDvv+AUhnp4CqqUs5JHPfca2JV8+/n/U2fZ9vp
X-Gm-Gg: AZFdTZcL/hovIt/thPc+DZvBFpIHa6s9HSL5yELuW11kkJxgBBgU+3yLi/3mSbb2NXW
 TDZE1tZ6s44lPEs+L0yLbWbPKJmLSpZE4M22Vl/ajvY4jPd2/v2oLWp8p9OJFRDOyn034DG0q2d
 oeko7oCW0IR6t7ZkYmLsTgjGaZO/z0c3jyMYqBTX9ejpR31OsOANbhEYWnxRRNeG+TJ6x5UKmWI
 hW1nszUvtcyH/QiclbMDfKPqQKV0M9Z4F7niX2zyexITegMMSlF22Gduz+FYhURFCquFwLcibQ8
 mge6xxQ84FxVMuzzB9KRJcZkdxO6sL0ffRx/5xrkm0Q57hjOQbT+s4ZCmtSNkq9aHMNucZNgJTm
 6HLIXS+qWh4zvY0Pz2J8hmPpFsjownlvZ83jt4j6ZPlC3IWjT6FFEKW2D5pWwzN7fGUyDWvqAxS
 RvT0x2XoMmOKJKjPFVJVkCyT0Qy3x13vNcqo5dXKsnPvnsOfNDp8Zj0N9YNMrHvZjYCeEHwyCNP
 0bLg52qlwMDP2nlhqwRAHxv47Rut5JehGdMoAa+YSs08ke3b3BFlh75VwMQqL1JfU2j0Qn2kgSG
 O0n4DYJebhZwwswcLBUTPzg/4c5IifWWAt3w8Too0kiNt5h3Q1f6m2awgGOFxhGgBxTptH+mw7D
 XWs//c5BBho+3/y5eVyjZqOxYBuwxi/9TTrhH75NCEDnbBLdy5Ebx
X-Received: by 2002:a17:902:d4c4:b0:2ed:2475:e40e with SMTP id
 d9443c01a7336-2f548ccbe05mr45494425ad.61.1797580181393; 
 Thu, 17 Dec 2026 23:49:41 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5095e389csm94211625ad.6.2026.12.17.23.49.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 23:49:40 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 18 Dec 2026 07:49:34 +0000
Subject: [PATCH] contrib/plugins/hwprofile: Fix GList memory leaks in
 plugin_exit()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-hwprofile-glist-leak-v1-1-9823067d3284@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAxA0auQrm1CJwTFqxgXFQpUJkCmg5oQ7
 s6Ay7f4fwWToGJwz1YI8lHTaUygSwZ1z2MnqE0yuNyV5OiG/XcOU6tesPNqEb3wgIWr8qpgpis
 xpHQO0urv3D6ef9vyeksdjxds2w7+ed2ZeAAAAA==
X-Change-ID: 20261218-hwprofile-glist-leak-429094aa171a
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Alexandre Iooss <erdnaxe@crans.org>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x635.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

plugin_exit() advances it to NULL and then calls g_list_free(it),
leaking counts. When rec->detail is set (pattern=on or source=on),
accesses is walked via io_it and never freed either.

Use g_autoptr(GList) for both lists, keep the head returned by
g_list_sort_with_data(), and iterate with separate cursor pointers.

Fixes: a622d64eea14 ("plugins: new hwprofile plugin")
AI-used-for: code
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 contrib/plugins/hwprofile.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/contrib/plugins/hwprofile.c b/contrib/plugins/hwprofile.c
index 87b0267ffe..976d23ee8e 100644
--- a/contrib/plugins/hwprofile.c
+++ b/contrib/plugins/hwprofile.c
@@ -109,7 +109,7 @@ static void fmt_dev_record(GString *s, DeviceCounts *rec)
 static void plugin_exit(void *p)
 {
     g_autoptr(GString) report = g_string_new("");
-    GList *counts;
+    g_autoptr(GList) counts = NULL;
 
     if (!(pattern || source)) {
         g_string_printf(report, "Device, Address");
@@ -126,30 +126,30 @@ static void plugin_exit(void *p)
     if (counts && g_list_next(counts)) {
         GList *it;
 
-        it = g_list_sort_with_data(counts, sort_cmp, NULL);
+        counts = g_list_sort_with_data(counts, sort_cmp, NULL);
 
-        while (it) {
+        for (it = counts; it; it = it->next) {
             DeviceCounts *rec = (DeviceCounts *) it->data;
             if (rec->detail) {
-                GList *accesses = g_hash_table_get_values(rec->detail);
-                GList *io_it = g_list_sort_with_data(accesses, sort_loc, NULL);
+                g_autoptr(GList) accesses =
+                    g_hash_table_get_values(rec->detail);
+                GList *io_it;
                 const char *prefix = pattern ? "off" : "pc";
+
+                accesses = g_list_sort_with_data(accesses, sort_loc, NULL);
                 g_string_append_printf(report, "%s @ 0x%"PRIx64"\n",
                                        rec->name, rec->base);
-                while (io_it) {
+                for (io_it = accesses; io_it; io_it = io_it->next) {
                     IOLocationCounts *loc = (IOLocationCounts *) io_it->data;
                     g_string_append_printf(report, "  %s:%08"PRIx64,
                                            prefix, loc->off_or_pc);
                     fmt_iocount_record(report, &loc->counts);
                     g_string_append_c(report, '\n');
-                    io_it = io_it->next;
                 }
             } else {
                 fmt_dev_record(report, rec);
             }
-            it = it->next;
-        };
-        g_list_free(it);
+        }
     }
 
     qemu_plugin_outs(report->str);

---
base-commit: 7dd6b27b579f15c83367b77f12317f453cd8c736
change-id: 20261218-hwprofile-glist-leak-429094aa171a

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


