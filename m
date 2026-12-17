Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 049FF606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H6xYEdsM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeJgC-0000E6-7p; Thu, 17 Dec 2026 17:10:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xeEPy-00081S-J4
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:33:41 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xeEPb-0005rV-HH
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:33:11 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-38a2a394335so1211899eec.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 08:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797525162; x=1798129962; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=J+x4YyMSj341v5V/vW5vADeXjj23tHnWiA3Al7TvYJc=;
 b=H6xYEdsMz0TEvtQ/64VLQCdPvFxTDwUT0sv/zlGeBhdO8LlGmVM0BrLljd6gZKoAIE
 GorETdtJrntdSYNjI1n/29YnSabDipJSERjJz0KCeQsdORQgJRRxlZBi1gC700cuSUAv
 MFi1w93r/QhBSoyOkBrEr7Gp3aNsbLYG7mr7sL51VYCHTsDi63Vcq5HP+jVvu9CAjv/B
 TM7QSojUSuizzc6so94BDo+Hl7G3j0J1eA9bp6W0bdNdc6i4VyRbx37Den9a8+Ny4IcF
 BexxgZahpVLE5khSJ/w9cRiUtnu0iuyql2MBx654tIRD+mcvhjEdPhLmRQQtIWkVsvKG
 B47Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797525162; x=1798129962;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J+x4YyMSj341v5V/vW5vADeXjj23tHnWiA3Al7TvYJc=;
 b=B7cDN7tX3elPawIExPQl/7s3X1CjKY9HH6xdXB9WSglGFSuIIJWpjebCJbyjwXbgtI
 Dl8UZ/5SssJoaABOI/aeLvYRZKkJIKT/wS/6q42GEwI5omKnhwrbhPV9lXnwg/d78UtE
 jiDtQJle7dQjzoqIt9M6c47LzCTjgOzACmO2bVUbvgc5+D8deGPixD/5sKOfyygztELC
 ywMvsGjugvczFa+MFV8O/N1nbQvCtPAUZ/QQStr/yKmlMhyLY7m4F5SbiXUs/H+Z9Vwl
 tlNjXN29WOU7KhOPRK/2b84TgHAvdFU/pwywRDGb7GVaGJughY+JwAmds0h4f74+rM4j
 c6uw==
X-Gm-Message-State: AB4q+uH5xs7nLu3OszFWzY7JZQ0AR/vY0aplMvuFHGd4YUIbx9gc0hg+
 U+1d/w4O6o7hceVA2zly1LMLnGy7/CJjRWcEReEpjnw+Iul4SndNlraKHq48dYRO
X-Gm-Gg: AZFdTZcBrI2931z3yN4aE8Fycp9zXsEqYE/9g5pbMMRHXAwwzyGTt0RyqnLYJxKVw58
 iw9EhXcLiY3WS3hXj9etybcTXUOemKeFofGnt5L7gyaAlg9GB9WgsDl5O2ji0jUl0EEjXYpLq5p
 9gynQMQivAv33a1q2P4wGKAPVhoHKifhMdiGkWRnJvbGodRFRsB9N8qifc28HVUVpEmn52zxl6k
 jluLD2NJBNFuDT2IzDC2lu3UNauzCKKTMPCXtv+rdD0nt9aHueqnKMPwJwoGOh1hM2UH3q/oqBe
 B2uFna1STc1Q+80pPCv4/baUifFl2sw9NyQTAFsJ6hHa3utrehPLcDoJobtAIhh4wT/hq9FqdpU
 +aP/pqDlfD6SMygAtNydEchvoH2NBafKutSAvsb4pr4v9UAOlEi9uioXxyjMVZ5zJ2rHENSLKdX
 jtNYeOnePpBk8X5vqqq+9SjLuX7J1++YVDz5IP+srd1Gg4KlsWOYxreSnCt3V9n8AX4A+DRLIUM
 N2TZP4bX73TU7V2DPuYoWVrSoUOCJiVFLg+GQ7SNRJz+ZkVvdvaOLwBIwiDnh3p30LC8JjRoc80
 O4w57e4dXQHinQq0rWFr1J3yuMH5ubNkCrSKiHODM0GeXQtzscFbR63fRUcB6LA2kk09
X-Received: by 2002:a05:7300:6da6:b0:389:cc57:b225 with SMTP id
 5a478bee46e88-38a725850b0mr2968517eec.10.1797525161871; 
 Thu, 17 Dec 2026 08:32:41 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a9308esm20155239eec.28.2026.12.17.08.32.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 08:32:41 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org,
	Peter Maydell <peter.maydell@linaro.org>
Subject: [PATCH v2] hw/intc/arm_gic: Filter GICD_SGIR target CPUs by security
 group
Date: Fri, 18 Dec 2026 00:32:38 +0800
Message-ID: <20261217163238.393451-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=boxzxd@gmail.com; helo=mail-dy1-x1332.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the GIC implements the Security Extensions, writes to GICD_SGIR
must only forward the SGI to target CPUs whose configured group for
that SGI matches the write:

- A Non-secure write ignores NSATT and only forwards to target CPUs
  where the SGI is configured as Group 1.
- A Secure write forwards only to target CPUs where the SGI is
  configured as Group 0 when NSATT (bit 15) is 0, or Group 1 when
  NSATT is 1.

Mask the target CPU bitmask directly against s->irq_state[irq].group
(inverted when targeting Group 0) before setting pending state.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5100
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
Changes in v2:
- Replace the per-CPU filtering loop with bit operations on
  s->irq_state[irq].group as suggested by Peter Maydell.

 hw/intc/arm_gic.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/hw/intc/arm_gic.c b/hw/intc/arm_gic.c
index 0236f45c3d..bd3ad819a3 100644
--- a/hw/intc/arm_gic.c
+++ b/hw/intc/arm_gic.c
@@ -1522,6 +1522,22 @@ static void gic_dist_writel(void *opaque, hwaddr offset,
             mask = ALL_CPU_MASK;
             break;
         }
+        if (s->security_extn) {
+            /*
+             * With the Security Extensions implemented, a Non-secure write
+             * only forwards the SGI to target CPUs where it is configured as
+             * Group 1, and a Secure write forwards it only to target CPUs
+             * whose group matches GICD_SGIR.NSATT (bit 15).
+             */
+            bool nsatt = extract32(value, 15, 1);
+            bool want_group0 = attrs.secure && !nsatt;
+            int groupmask = s->irq_state[irq].group;
+
+            if (want_group0) {
+                groupmask = ~groupmask;
+            }
+            mask &= groupmask;
+        }
         GIC_DIST_SET_PENDING(irq, mask);
         target_cpu = ctz32(mask);
         while (target_cpu < GIC_NCPU) {
-- 
2.43.0


