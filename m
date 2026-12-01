Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0AA606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 22:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=r8CIqQKp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYWJz-0002sl-2S; Tue, 01 Dec 2026 17:27:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJR-0002dG-JG
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:27:03 -0500
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJE-0001qe-ON
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:26:51 -0500
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4a32576da88so7154082f8f.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 14:26:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796164007; x=1796768807; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3ppBvFwYQpWH3qdThkzYywdXxt7gtyDbOyT4LiH3KKA=;
 b=r8CIqQKp1uUmyVgW37QTCGNnCk8rnUNHyUjv3MuuLt7qNezLUJEPHpF3Gn+cU9xqnq
 uKyTAaoYCYzGZ4JtqdC3SaO8gKw08/YP76sbJ78GEykDMt9WEtYQrK4Ay0RiDEU9/ONq
 9+srHATJEQsAQI6E/WswHJY6SLXETnD8XHicmKvryFG6Sr1TzOKghtpZdVtufIxlE/6V
 4xV3lHLDqa45vvowo5oGo8OmV35gPCfjaRGm8aFi0kE9FOg9ZkzgikVnztkJb7yLucri
 fo5ywQTqsAHbTNlpXZMg9zP8E2QgNG8Bw4r9s6BYEWrPM9ID/h/rNJP+eTntAk8gGV9l
 b5Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164007; x=1796768807;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3ppBvFwYQpWH3qdThkzYywdXxt7gtyDbOyT4LiH3KKA=;
 b=hUYFHkfm60EJ7UNyerEAENnmbGctas18TDFEn1I58V/C6qrZ7aqoBCunrd8ZQQigxq
 b30X4qcs2KjbDCiXVfYcmUEttLrmdy4sHJho/IZftbMIjYuXPf5C197kHx1GlFLYKLs/
 9UbyFiIjQTEBYxlccdtyx/w9/3QJ+MTzsypMjVOQ9Rx6dyzyqxGH7AJhzoapCzQxh1G1
 z3vqmMSpfpLMgxfA7t7RGO+KNCQ3k7yd5Lf7WpfafimNWwOnr4PJmKLUbXwAHv7jIcoH
 sRl5yNDZJMq7ZyAP/y2Laclt8LSANFhuaxwUVBeLvCSFNEyR8riWgKEdSJiw1QTXMakM
 Dd8A==
X-Gm-Message-State: APuU4Z91NdT9gbcsOAEQMXajPl/lLlJtCa/7fZZpHyytUB8oFXYBJ+u3
 gZG3amP29NH6rklT06uf5u0QB9Wagqiw79eACT7rDnnhwaPeickpiqYNnSQjKLRKEk+uJl7fMBz
 ODr4P4OE=
X-Gm-Gg: AZFdTZcM5nQmQd+sBIFxp4P058vg0EtUcse3aCxxEappVdQKAWHS8pMdFs9h/dTyC7K
 MSb9x1yS7debkgdo4hsHQGlS6gihXBlTbRgKb99+/1Kaz1eDCmpo6MZEvcPGifVXjrDGNKcl9/k
 cLdgUwUTiNl5nUJKyQenRzk4YJ5y/1E93ficsBK0w7qIm7CPrncggn+bXxa0mfagjj5PZFmHgEd
 +th5T9gDwyMKXbiQg/BTI3igFInGFqg7cGGt9UOfBSYAo+Zm6X+sFSbtY4GognOu3R7hHCQDwkK
 C/F6CkaNWDM3kfIhyiz9NPuk4PAA1Uf9/zY9voxBK+Qykysbfb0LW9l4uKJtzSGkGH50chhc+JG
 y0VYAmOVACC8DJrdmOwmyfdNTELMHOMWnc7F9UNDhc3HDLjC08CCLRATHMfjRNzMkRyFxsqpE7T
 uvVAPTxA2ja6vNVBfbqtaUiQwEDDqJBFyvGjHAVxEGe923FseSE6EvVKzOUgJgT0u5x34vvmys7
 B1QRkHiSrMfj7ZRNT6wuZzD/EYu5B9nQGozhePgmHfaTxbYkDQ/cScnhM++4egFvnCSUCDBwaTn
 NkpLJElkm7EVIfM3IpHCT1SVKmGIjS6e9bJ+Tr4uCgt/WqX/yJyxU3ekPxloUZ5NyZs2P43fnrn
 ++NAHcdW9PqbXV9J3HXcLMUVn5OJKZKlnF9y7+f7vuIDs
X-Received: by 2002:adf:e197:0:b0:4a4:14db:233b with SMTP id
 ffacd0b85a97d-4abb3678774mr66184546f8f.12.1796164006647; 
 Tue, 01 Dec 2026 14:26:46 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm67977856f8f.25.2026.12.01.14.26.45
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 01 Dec 2026 14:26:46 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 04/11] target/arm: translate-a64: implementing
 btype_destination_ok for BTIE
Date: Tue,  1 Dec 2026 23:25:36 +0100
Message-ID: <20261201222543.49402-5-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
References: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wr1-x42d.google.com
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

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/translate-a64.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index d5e4b3a8fa..f02c623d94 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -10987,6 +10987,34 @@ static bool trans_FAIL(DisasContext *s, arg_OK *a)
     return true;
 }
 
+/* BTIE variant of btype_destination_ok */
+static bool btype_destination_ok_btie(uint32_t insn, int btype)
+{
+    if ((insn & 0xfffff01fu) == 0xd503201fu) {
+        /* HINT space */
+        switch (extract32(insn, 5, 7)) {
+        case 0b011001: /* PACIASP */
+        case 0b011011: /* PACIBSP */
+        case 0b100010: /* BTI c */
+            return btype == 0b110 || btype == 0b010;
+        case 0b100000: /* BTI r */
+            return btype == 0b100;
+        case 0b100100: /* BTI j */
+            return btype == 0b011 || btype == 0b101 || btype == 0b001;
+        case 0b100110: /* BTI jc */
+            return btype == 0b101 || btype == 0b110 || btype < 0b100;
+        }
+    } else {
+        switch (insn & 0xffe0001fu) {
+        case 0xd4200000u: /* BRK */
+        case 0xd4400000u: /* HLT */
+            /* Give priority to the breakpoint exception.  */
+            return true;
+        }
+    }
+    return false;
+}
+
 /**
  * btype_destination_ok:
  * @insn: The instruction at the branch destination
@@ -11006,6 +11034,10 @@ static bool trans_FAIL(DisasContext *s, arg_OK *a)
  */
 static bool btype_destination_ok(uint32_t insn, bool bt, int btype, bool btie)
 {
+    if (btie) {
+        return btype_destination_ok_btie(insn, btype);
+    }
+
     if ((insn & 0xfffff01fu) == 0xd503201fu) {
         /* HINT space */
         switch (extract32(insn, 5, 7)) {
-- 
2.54.0 (Apple Git-157)


