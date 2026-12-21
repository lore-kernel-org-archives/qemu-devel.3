Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77BE606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 23:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0PeUfdYi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfmwA-0001Bl-Gc; Mon, 21 Dec 2026 18:37:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <danielpaziyski@gmail.com>)
 id 1xfmw5-0001At-4Z
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 18:36:57 -0500
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <danielpaziyski@gmail.com>)
 id 1xfmw0-0003jb-UR
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 18:36:55 -0500
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4efa726c156so20234f8f.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 15:36:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797896211; x=1798501011; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/ScHvDaT9WQuSUNJnkLwR7/ZbAntXvLOAUgrOkvdBhg=;
 b=0PeUfdYi5/aXPrfHcLUHRzOH8Ni7AHu7XA9lVZ4j2ZaKVey5Xf30SXeDDsXyifAb+y
 FtM0kO2t2rHYdbWLbAPmSoMU2VUUOgsn7pH5Q4bOFj0o+QdhEN98g9CWecMyMFb9Enrh
 86H3+kySZia8g3UknU4aFw+kZaqzYI8e0LuNfzN9tljjOqzIXUX5Fo6pIfELtwztCxha
 4+X6Chc/bbm+V2t/3PukSWmgvBwnUk4+iBVPHBw21/lQzulhDZMkmzM9CFILyoy8moCC
 bLoSZZBoM88UMQ9Mk84a5x1xie1Bi1gibtWPMCbbJ4Ydb7L89D2+h82YKqGhfD2Vs+ws
 NQkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797896211; x=1798501011;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/ScHvDaT9WQuSUNJnkLwR7/ZbAntXvLOAUgrOkvdBhg=;
 b=GwhjHXwmv7fd4Rek+gUu56Lo5NCd/AdAkSEIezeDWmXc3Zw8lBohNwcXA+tNS1vFir
 y5hzYxHIaGHWSQwDC5/Iig5GmzIjEybC/RMtX1WXSg888ksskX9U0qo7otJpQWCRsw52
 4Iby3dGDzM1CBDeSF+PeEzDH+vWDTqLAAlRVgXOdo78XN6OnNn4N9qFz/C4WenZZlNly
 90SnD6MLx1idMZRrBZ3ntcfTG0AqkQHGBSCKpjVnRV04ohfBM3/6r1t8I+beV4/2Nndt
 T+xd/Blg2Rg2f/kwuX5H+qUH8ZfOmj9k+VG1lYx0gBce6ltW5WUKYBqgcdYXyXsOfBZH
 Y9/w==
X-Forwarded-Encrypted: i=1;
 AL+hErGABO/vI42RNBqlseIv+ygZ0Gq3e4HmtZRt8ypfaLMFNixzMOgrh7p7fy01bsYr+2x5WpEYfEghqbO5@nongnu.org
X-Gm-Message-State: AB4q+uGvCp7AaOx+PQs5qoXRwrMg3XgTr+Vjaw8UqKhnfQl/P3Ec7kjM
 xGSn54eE1f851Q4oBonncYQlhPGWUDep8rk4Bun48A+WM9yGNfxNXkM6
X-Gm-Gg: AZFdTZdB0V+1lTS4sPA+spDI0oDUKhGluAlgicHllsVX1Ezv4CTtE4rVgQveWPSRCTh
 vuCResq4m5HWPsjV1vn52gZPXvfk4A1YJ8BOfLuoKb1hVP+z3ssX6d3xLT4PwihxK6KOuT6q/DE
 WlmVUEcSluK5jal047qZs5fR+7ub+YoBmj07qtT9ni6nw70hab772ZxdlVZJryJNC6bdxXvGVWW
 oW9d1v747GHSAY2uPb5OfrzLo6Q1y26coTQ3za+Eq+uL/jlEv9cRsGEjL37gsZWNy5+15JHRPJS
 CoAlEG0XI7qd1anIyZT2a8CTlaYEMwiyzqyogVu7fjcSCV4hlJeojaDKJmEN7d225x2lVEniQRx
 2zvOj0joU8Kaibr5TSPknqILOo8lCic5v2Z2q6APQ2o8cQ6ZZQLo5wQAn2vTdWhj+/KZT8iR/LO
 TwvEtAp+gSZovWnOrqCFR1qhAS4/5u+ejsPMxu1Sye6P1CaIWRbdZQi7rca+WT/BmvNIewlYekn
 t8ICXdcNrKaEhg2Swa6bqGOngeileJhaxUh3m0luDw5cssWKXYfDu2PnA9BuqMaQpCf1nL3yuHU
 c2iDQI68p3u/XOI1Hu2VCYRviHumHh8L684APiqi6kd1IXo5jca0Mt7/AHnLSbXtv/M8hKRlRCQ
 WYfB9Mg==
X-Received: by 2002:a05:6000:144e:b0:4eb:6b22:7a05 with SMTP id
 ffacd0b85a97d-4effb74fc8fmr431724f8f.0.1797896210776; 
 Mon, 21 Dec 2026 15:36:50 -0800 (PST)
Received: from AtiePC ([79.112.134.226]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419895sm18776766f8f.22.2026.12.21.15.36.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 15:36:49 -0800 (PST)
From: Daniel Paziyski <danielpaziyski@gmail.com>
To: Elena Ufimtseva <elena.ufimtseva@oracle.com>,
 Jagannathan Raman <jag.raman@oracle.com>,
 qemu-devel@nongnu.org (open list:All patches CC here)
Cc: Daniel Paziyski <danielpaziyski@gmail.com>,
	qemu-stable@nongnu.org
Subject: [PATCH v2] hw/remote/vfio-user: fix msi state setting loops
Date: Tue, 22 Dec 2026 00:36:35 +0100
Message-ID: <20261221233635.15658-1-danielpaziyski@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=danielpaziyski@gmail.com; helo=mail-wr1-x433.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vfu_msix_irq_state and vfu_msi_irq_state iterate over a range of vectors in
order to mask or unmask them, but the upper bound is incorrectly specified.
Fix it.

Cc: qemu-stable@nongnu.org
Fixes: 08cf3dc61199 ("vfio-user: handle device interrupts")
Signed-off-by: Daniel Paziyski <danielpaziyski@gmail.com>
---
Changes since v1: https://lore.kernel.org/qemu-devel/20261221231841.312202-1-danielpaziyski@gmail.com/
 - add Fixes: trailer

(sorry for duplicate! qemu-devel slided out of my recipients lists).

 hw/remote/vfio-user-obj.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/remote/vfio-user-obj.c b/hw/remote/vfio-user-obj.c
index eae8a799f1..c0203529c3 100644
--- a/hw/remote/vfio-user-obj.c
+++ b/hw/remote/vfio-user-obj.c
@@ -620,7 +620,7 @@ static void vfu_msix_irq_state(vfu_ctx_t *vfu_ctx, uint32_t start,
     VfuObject *o = vfu_get_private(vfu_ctx);
     uint32_t vector;
 
-    for (vector = start; vector < count; vector++) {
+    for (vector = start; vector < start + count; vector++) {
         msix_set_mask(o->pci_dev, vector, mask);
     }
 }
@@ -632,7 +632,7 @@ static void vfu_msi_irq_state(vfu_ctx_t *vfu_ctx, uint32_t start,
     Error *err = NULL;
     uint32_t vector;
 
-    for (vector = start; vector < count; vector++) {
+    for (vector = start; vector < start + count; vector++) {
         msi_set_mask(o->pci_dev, vector, mask, &err);
         if (err) {
             VFU_OBJECT_ERROR(o, "vfu: %s: %s", o->device,
-- 
2.56.1


