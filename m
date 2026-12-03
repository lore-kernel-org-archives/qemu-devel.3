Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E92606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:46:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sk/Gr0Xj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZAs7-0005on-Bu; Thu, 03 Dec 2026 12:45:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZAs4-0005lx-0V
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:45:28 -0500
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZAs2-0003yk-Cx
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:45:27 -0500
Received: by mail-dl1-x1230.google.com with SMTP id
 a92af1059eb24-1b5d5fdefe2so17594c88.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 09:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796319925; x=1796924725; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Dufpqp+Ty89KZFl9BQpBbtiBJEPnpCh/SqwiRlnvwmI=;
 b=Sk/Gr0Xjc1u/RuSOWsnxRBxdLoWoYNb2l1DsN8wASZkwwziNeLi92BAAyNUNvApBRA
 oTdiyfXbqn/UTD/ZZ1vPVe/s8XWGC15HsMPYcr6Ae9JNleXE0VyaBgUXkRvPoQCjpktq
 LhJOWkwduC65Xk+McuuhjU870pdKQjSYQCqOhcAGPKCI8She0nJHM/pPgNZD0TfCZVDj
 cWgoGfGe7wkZ233qiyZAgBahEXdJuxZOn65fxij3vetLt/vrei+pzKJz0wwgcp1U+5cV
 HD0TFuwBMM/ngm5ULSnX6JPSDHgkpncvPlYAq6fNGzxmmH/OWozdXA8T2+2NEJ3P1rOW
 hVyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796319925; x=1796924725;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Dufpqp+Ty89KZFl9BQpBbtiBJEPnpCh/SqwiRlnvwmI=;
 b=QzuKpTh1x/oFY8B6Ul+OmmIOneOXyGADG3Nx4AHD4i+doNmGqS8Nfe6BrENq0PhCV+
 uLTtq7Pbjt1SGQINxM3zOEJazsxKCTQjvA/yk+uneNM9AOdCGrkE9xOCkmW6ob/r7hB8
 pZBfqqMoStfQQJ4292AdkjlFTmYRmlXMfUHq+siqYCXSS8HC+GFRcXwlTd3tYcR5yBrJ
 3lZkPxmbpKA8GAl7iPy7XrrXBezAdIIUDXiKqIYG0OJxt3pWcx9qg8n4B9XDxl6TLMCW
 RsHd7v83GtGRP+RSi0WFoA1xeEQf4CNGOXHzXWDKwFBBlQmk7R2HuO9kTkEBFxq8WJ3+
 Zouw==
X-Gm-Message-State: APuU4Z/k0ddF8onVVW/mcP4sAI3O0V8ulVbxZp856kKCOM6aOtm0Rsay
 /bjAStu/3a160q58jKlEEpHMLlypemZVRnx+Pjfkov7WQhEPKmbEQJCkAdkNwzZJzDBs/19o
X-Gm-Gg: AZFdTZe+Yk3fdjbK86jM1LXD2+x/D0aA1KZJt9fIxAlRfW/bS+CtXThTR+7vIZwagC2
 mgKvDYPFy+uA7qfp40Uozd7Gxy/V+Daiom6pQq8NpPZHCYAxvTozgMljEmhRbkpkK1eWS0lgQEp
 H2lpZfwZAnOrufGFbio8AgzHK5/tFk357OidyssQl69xxU8NSqj/CMeHymR0gsaF+15qHRHjFhF
 IVH2OwrgMbhmPdbTkYZ4f5hisATWykOnTzgTVZ5G2B5/uSOETUUgUMa+Ray7VvB4drY5V9WBDUm
 KlMF0DbpFyMgenJ8aKsoLnMmsx9jAGLyAdJUV8db+H0+sNpoRovohJuZzafhFXih4ej3PLhfE2T
 GtsQRu7anIipR87jisv4A1nIQPE6gSNpaqL5aNemFUfc2jS/EJ44TKdEd+NzPn6+7JMNT+DyjuW
 becbzjIzKbJLlQMfw7lxZKLpefA810f4klLIiqjoFIqySbqgl+O+XnzafOO6nVQc4ANlDP77f50
 y75WpoSrZcQXoyDs9JPQ1ttYUyvPU4si5ZTJnmFBfwtv2aWq8EllnesNkA9z98C8nCQUy2Ob7Qp
 xj6iMGqCFlk+FZjiMlObBVFjjurzc1eOB8cy3p6p5B/CzGs18oSh6NQ90sxKEQDw2TJjijR3ZVn
 bk08=
X-Received: by 2002:a05:7300:51f6:b0:384:7b4c:8564 with SMTP id
 5a478bee46e88-3857131a749mr48085646eec.41.1796319924576; 
 Thu, 03 Dec 2026 09:45:24 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([45.59.186.47])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386c7c62a91sm93764297eec.17.2026.12.03.09.45.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:45:24 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Xudong Zhang <boxzxd@gmail.com>
Subject: [PATCH] hw/intc/arm_gic: Filter GICD_SGIR targets by security
 attributes and group
Date: Fri,  4 Dec 2026 01:45:19 +0800
Message-ID: <20261203174519.177013-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1230;
 envelope-from=boxzxd@gmail.com; helo=mail-dl1-x1230.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enforce GICv2 `GICD_SGIR` security and interrupt-group filtering per Arm IHI
0048B.b §4.3.15 Tables 4-21 and 4-22 when `s->security_extn` is enabled.

Reproducer: https://gist.github.com/canxin121/14b3145235683801f21323d69b1b24a9
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5100
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
 hw/intc/arm_gic.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/hw/intc/arm_gic.c b/hw/intc/arm_gic.c
index 0236f45c3d..9d7b22421e 100644
--- a/hw/intc/arm_gic.c
+++ b/hw/intc/arm_gic.c
@@ -1522,6 +1522,21 @@ static void gic_dist_writel(void *opaque, hwaddr offset,
             mask = ALL_CPU_MASK;
             break;
         }
+        if (s->security_extn) {
+            bool nsatt = (value & (1 << 15)) != 0;
+            int filtered = 0;
+
+            for (target_cpu = 0; target_cpu < GIC_NCPU; target_cpu++) {
+                if (!(mask & (1 << target_cpu))) {
+                    continue;
+                }
+                bool is_group1 = GIC_DIST_TEST_GROUP(irq, 1 << target_cpu) != 0;
+                if (attrs.secure ? (nsatt == is_group1) : is_group1) {
+                    filtered |= (1 << target_cpu);
+                }
+            }
+            mask = filtered;
+        }
         GIC_DIST_SET_PENDING(irq, mask);
         target_cpu = ctz32(mask);
         while (target_cpu < GIC_NCPU) {
-- 
2.43.0


