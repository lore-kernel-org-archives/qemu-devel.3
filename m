Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68726606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 23:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIIBvPJa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfmen-0005TT-8k; Mon, 21 Dec 2026 18:19:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <danielpaziyski@gmail.com>)
 id 1xfmec-0005T1-ET
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 18:18:55 -0500
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <danielpaziyski@gmail.com>)
 id 1xfmeY-0001vp-GS
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 18:18:53 -0500
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4ec5c465e29so15110f8f.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 15:18:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797895128; x=1798499928; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=71Z+mFQWhkGmLeo7sJoHSrdD3RKomPjBw6UtoOuWwvY=;
 b=rIIBvPJa86B7sZIYFjcOJiOECVU2HEbkGs8pldCjuW4MvASGKIeTtmhSyh7wgMVBPW
 uxq/ARofzzNgpjz1S4vsGUWm3pjK0SnuxqCNUi+0i1hcEO01YnR235iiWFS8K0WiLzpP
 CxUNLHWFNOlNsmte3c3gf6OcHQt0K3NRe4GhaTpiDI9eT7FXqbnlhsbSOvxttnF13ZVT
 N5Jj23Ae4bCjZH9svLyP3T/HHz2Z/nQBfpOCgKiiM0+iaKWo/JPcgtt2aWA7Lh8ZI/FC
 zfMZuvr1AqyWEVrVNYwOOg7HXWj9lW7E6lppzqyg2q5yvx7orPYk59VbzX9MiDxBBnBE
 7IqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797895128; x=1798499928;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=71Z+mFQWhkGmLeo7sJoHSrdD3RKomPjBw6UtoOuWwvY=;
 b=FQOPRlx92mQheom8OihOzGlBGOnpegD3V8sU1JKZXUqMcbU5gL3Cd3Sxp5WkFW5t0Q
 QFi63rRKzqgbaGoqOQkNKII01DFrfYXTam58VqioPvli26Ct4dcjzisluOo9hPoEagGo
 bgtREnr+RIXE+EcOJuB+ujowy7sMQf/vK8qReVBbJT1PaC7ssLNu4j8wYXUdQmiKpwre
 +DwixKZyM4Le8JCB3Gjvl4VJzhnS8HJLC6NTPK2JrAp5eCUp24hYdEI/jltyfLBWoCwh
 Gm5e9Dr0UzkSfk+UE0l4QYvQ3OggpNmzV3bF/SUCgL1ad8kCDGt6Iu5LUA6xhDMhTjM2
 zoWQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEi2kcTGD4M7btm9I6TMwGnORsPSKblD+ziHHhsrlxZBmCe8cC4AlOAXw6lX4xf09A8SIZ8iJW9i7OZ@nongnu.org
X-Gm-Message-State: AB4q+uF0yBjhYExRGPzjatbo+UD7ItALkv9J8nF85N06sO+jVhiY2xV2
 zBK94QC9cF6OMx0MVU2WwuYqTLYrLEl599FkUSraeWc3sHLHOMtPfK0T
X-Gm-Gg: AZFdTZfc4R0OtYOvRyooaK1uShHAoLmR3zQasP3v87ML7+ofOUeeEW5WSBdJSvRykUc
 mvaENV0A9oCwqHHAxsHJC3hH/m2jnPIO+OIUjQ6orsSXYVjAtYolXx+COmFINIuHkF7qcPscc95
 ZApPOOB/d/2yP6GIy5h/d49VuyEyTwgb7rRTvLx+QX99j8/Gsxt1zpYPDVaJd02kMqdQsSiCD3w
 e6tJL40d6bt0GWLIb7NniSDDF7QajHsNAriRBeM7ArqW1qgs4ZaPpmh94CxWEOOkDe2+arSpvth
 MKC60mrDO+UpHG9fltYJGGrnajuVaE/ZKsGjWLHQ3EuynROL0pqnLaEMFDNyYyYQM9NH5Yix6OG
 QPa5P2vAunhiBhvsr7GcQvVLjdrf5bU4/924SRu2Py1KlmpWW3ePg0d3/YDgge9t/lxLwyqLG85
 rX8EhT73tqZ0GQtTKg4wOQqheXbkz1JaAuA3Y9xXJNJbBN9WdWL7iT8xDtfvmzs+nyecbO1YqkS
 TJTvkuhjlrhFjQKPgKk6Cxjr3yT3qIfInhFMOygTCp521CUEk0tGnmXKRe5sS9SG6pI4LSo9coL
 6PO+fzNTCkdz6pTpZmppvNHCGOes6tTkbzXdDz6garCNnWa4lnK6FBiE+YVY8jZD0b8wj0Kr0m8
 L6Eg9DZnPwyKU7LIuHYhL6qgGsiU=
X-Received: by 2002:a05:6000:2b85:b0:4ef:a5a0:bb76 with SMTP id
 ffacd0b85a97d-4effbcc9343mr148873f8f.4.1797895128308; 
 Mon, 21 Dec 2026 15:18:48 -0800 (PST)
Received: from AtiePC ([79.112.134.226]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eedde09e1asm16891090f8f.5.2026.12.21.15.18.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 15:18:47 -0800 (PST)
From: Daniel Paziyski <danielpaziyski@gmail.com>
To: Elena Ufimtseva <elena.ufimtseva@oracle.com>,
 Jagannathan Raman <jag.raman@oracle.com>,
 qemu-devel@nongnu.org (open list:All patches CC here)
Cc: Daniel Paziyski <danielpaziyski@gmail.com>,
	qemu-stable@nongnu.org
Subject: [PATCH] hw/remote/vfio-user: fix msi state setting loops
Date: Tue, 22 Dec 2026 00:18:41 +0100
Message-ID: <20261221231841.312202-1-danielpaziyski@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=danielpaziyski@gmail.com; helo=mail-wr1-x432.google.com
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

vfu_msix_irq_state and vfu_msi_irq_state iterate over a range of vectors in
order to mask or unmask them, but the upper bound is incorrectly specified.
Fix it.

Cc: qemu-stable@nongnu.org
Signed-off-by: Daniel Paziyski <danielpaziyski@gmail.com>
---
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


