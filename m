Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE260606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 22:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=M1ezWYBG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYWJx-0002sJ-4m; Tue, 01 Dec 2026 17:27:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJX-0002gi-27
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:27:10 -0500
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJR-0001s8-L3
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:27:05 -0500
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so99545935e9.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 14:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796164012; x=1796768812; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PpJZXZEx+Z499pumZB+AldJYa8pyhuI8DsUTX06+nUM=;
 b=M1ezWYBG1EWXpvR3EHA9A5mJ7at/VX4nVNqoW6N1V4HRYSbqp20SdPD98e4wO89FdR
 CdAGn93auMSfZb4q6WxUAL9cKXpseLMnr5DBBtFBrhyyWkUNnvEiV9pqKM0+wLbN4IO4
 CWGIzE270rWr3Kzc60rHYy1+UpWst/qjZJMSezhbK4IC3ZLT4GctbHFWjWQBetuNcGJD
 R4sKwXIVfOoWY4OAH6JSMjfyhTX3SfWZif6S7Y6RJONNzemr9FIvasHUnAZMko3ZpNDZ
 WV7rTrWZLHpgXC557Eu0pmbJarvLtQL9Na2eFcZMJ2ca/ZfPTJQtam0gD6laPeShgJeT
 2Dig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164012; x=1796768812;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PpJZXZEx+Z499pumZB+AldJYa8pyhuI8DsUTX06+nUM=;
 b=BZdtwuuhFotIBtFnq+VQ+n5Dgs2Ld6Da7RGmeSDG8jc7o39FiiYYm/qlJo2dO5XFoc
 rnFQiBWpGKUYg1z+DjgWmKvGIDcl1QvGdEhdHbcqmV2uhVlCWMrCg6VYBoIM2wkaoXt5
 SMcqxgHh5wJY5Gx5HqIju1zGwpfgSYalDn1kWRJsXXwO+SIiqLXGKDeORKYqTxJy9Q2k
 M66kH8n0YG8exbL6DTnnkGDdCWBUzV/G1u2ZZEczmRgU0tPfNdPDyzO4B2HaHn+i5owg
 TTsVQlxIEI5d9PJWbyjddVa7sevTr3kBFww+UbuBzZ4iJ0o6apAdc5gx5YERDhUM0C/k
 3HYQ==
X-Gm-Message-State: APuU4Z822l7O3xIo6J3a6IAMkxJLIjndZP+U+cVKtYl3RSK25292rO5S
 ZoxnJbpGJ+JpVyg2zJOegH0KJQk3lawDYytNM7OslSDJBY689NV/C0xuP5vdhTiD5y8KOfuPoP5
 zgo0V050=
X-Gm-Gg: AZFdTZfQLWfUpRIkdGntCn2JVuOtsfSCLBt+dgc1RHO+X6kxAl0+1Q6Zj9cN9KU5xuc
 LzpsT66sqa7twMRnOfIAlogeXbZP5P3NqPP2c1OfYRjXmxmpoaJO0IISaU8zo2ttXGelWDStFZc
 6gPxTPBK4I18a9PSZrxunE4U7wuEnh3vAM/2IyfrXerRgaE5VZzOQLFX7WOfvOSWxKxDnGLJPgI
 HI5qTrYR+xmEb4eHlZ9kilI1Cw8Vj7loh++SfC24ZjMDJEN5f3nadJt3PFeTwiZIDy90zeiAOKg
 LsKYyXZMepfAbGiWuxWSGvkNvk/KwI6D+uge9RinRWm14P0uJ7HDem4Mz29co3l5X7P5/CamKc2
 U0QJ58SYUyBt5l4Jdi5rmpnnuXpLpt5YTc40eJObYl08BpnWzT3HXEtPxURCugotnfjv93f1xRN
 BJw1BOQVzpfbtGJCUMIB1KMChFR8dRE7lk9qGRXfmHZ6mDqQ6cR6eN2GeMjB8EcaGf0pt74+ipf
 41qk9SSBI9UTCo3OffyxDcHwfiJnPv2VsHPcHXunNaKBwDGX1uZob4wjcIh6m6/tmu31G7UmEjU
 XAkaSwLkE6qfiYbscOe6H1THbx1RfiPHDV/KaBQjsoECV59cVFl6T0HRao6uYHdo0xY+aeULx75
 ta3nG4ORR7ZFQvXZfxMa8z8wlGf0EWXTeFayUQAlkYJaz8Q==
X-Received: by 2002:a05:600c:530f:b0:4bb:680f:9a3 with SMTP id
 5b1f17b1804b1-4bb887e220emr761015415e9.2.1796164011747; 
 Tue, 01 Dec 2026 14:26:51 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm67977856f8f.25.2026.12.01.14.26.50
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 01 Dec 2026 14:26:51 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 07/11] target/arm: translate-a64: set BTYPE for b/bl
Date: Tue,  1 Dec 2026 23:25:39 +0100
Message-ID: <20261201222543.49402-8-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
References: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x334.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FEAT_BTIE has BTI on PC-rel branches, add support.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/translate-a64.c | 34 ++++++++++++++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index 598349e48e..c883fbf1b0 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -1783,6 +1783,36 @@ static inline void gen_check_sp_alignment(DisasContext *s)
      */
 }
 
+static void set_btype_for_b(DisasContext *s, int64_t diff)
+{
+    if (dc_isar_feature(aa64_btie, s)) {
+        if (!s->btie) {
+            set_btype(s, 5);
+        } else if (diff >= -32768 && diff < 32768) {
+            /* small displacement: btype = 0 */
+        } else {
+            set_btype(s, 5);
+        }
+    } else {
+        /* no BTIE: btype = 0 */
+    }
+}
+
+static void set_btype_for_bl(DisasContext *s, int64_t diff)
+{
+    if (dc_isar_feature(aa64_btie, s)) {
+        if (!s->btie) {
+            set_btype(s, 6);
+        } else if (diff >= -32768 && diff < 32768) {
+            /* small displacement: btype = 0 */
+        } else {
+            set_btype(s, 6);
+        }
+    } else {
+        /* no BTIE: btype = 0 */
+    }
+}
+
 /*
  * The instruction disassembly implemented here matches
  * the instruction encoding classifications in chapter C4
@@ -1793,7 +1823,7 @@ static inline void gen_check_sp_alignment(DisasContext *s)
 
 static bool trans_B(DisasContext *s, arg_i *a)
 {
-    reset_btype(s);
+    set_btype_for_b(s, a->imm);
     return gen_direct_branch(s, a->imm);
 }
 
@@ -1807,7 +1837,7 @@ static bool trans_BL(DisasContext *s, arg_i *a)
     }
     tcg_gen_mov_i64(cpu_reg(s, 30), link);
 
-    reset_btype(s);
+    set_btype_for_bl(s, a->imm);
     return gen_direct_branch(s, a->imm);
 }
 
-- 
2.54.0 (Apple Git-157)


