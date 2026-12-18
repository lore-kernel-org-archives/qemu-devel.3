Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D464606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5MsKa8a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaDK-0004TW-Rd; Fri, 18 Dec 2026 10:49:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kingjinqi729@gmail.com>)
 id 1xeZoH-0000PS-2f
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 10:23:54 -0500
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <kingjinqi729@gmail.com>)
 id 1xeZoE-0006gp-EG
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 10:23:52 -0500
Received: by mail-dl1-x122a.google.com with SMTP id
 a92af1059eb24-1bbf8d5afe9so1156559c88.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 07:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797607427; x=1798212227; darn=nongnu.org;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XwZebX4buuQJqvQj1+CrdGsx3zYo5NxRW+xi2Vl+tm0=;
 b=L5MsKa8aBnY1+L0iZMAdsE25z069ISmGN7Yebcn3//drB/pTb06IXRUmUlYjqLz5DE
 5w2r8X11n1+nIvulWe9c3Q3c97wij06zBb+yoGzJM7+YZR7TqeiacTLmtdgWWDTQG1gX
 y3sC0henIsNIKUb1GWRtqkw4jZPaMeDawOIHLePHOMqEPCMYb97InZhb1cJ6MtM+zTZ5
 +2wZf901r5isYDAsBnAvBBEhkuGs2Yff3hwS5p+ABtCxGnBSm8BkDoyoc29epuLLWf67
 I0squnpw6igzZRdL7jf+m4XcoYQhtOBR5MAWjpk6JVo9qlZRcRmpB5a2W6EKcjQAZ2jJ
 4pfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797607427; x=1798212227;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XwZebX4buuQJqvQj1+CrdGsx3zYo5NxRW+xi2Vl+tm0=;
 b=E2hCCohsmvoL5exVORnGNNvMCHBfgi4suo+O+5sxEm2LOU5r4Mcc1e7DM7SWqhVRCY
 KjGcQ0bfP2JPmUpqIi3521vlNMamyFbQ7Pp9m9NFwHVhtzr2q1nv67w1ibQyBmauDurH
 2GoJ4p1lo+nZ8oVC14feMaD1UvgqhC4xuQEGlL9LimW9CCqzg44f4GYkbmhobQatwcFv
 hDqJT4R23486BaxR0D9TRhNIDybvWilKulOzJPzw7yxDjhNclrWqCDSGgMZ28M+R9s4Y
 1PAN3mue1C/5w56nG7Ccz8uDxT2RRh5uzWhhYEi5sHGrIoBvqhwgSwFz4FHkpQsgomlx
 H1bw==
X-Gm-Message-State: AB4q+uHbEJ2VdU9TGn20zNOOgzFW5wgwtAPCzeB50UUzMbRXvLI1hjxi
 tvZ0zW3gfLwhbuxIn1atV/xm3NV+k+Pc+vkAaFQN2Z1lXrYb/8bLKNymBgyQt8XznRL0
X-Gm-Gg: AZFdTZf8k/GLeW4bH34gQpxu4gdZ8/JVbnwnWCg5Ezae+oM4YdPpif1OQeszSheaWih
 PfsbixlbmDvJcx/WpdBtkanmRPJH2wJrknkdl5o1s5O6TBtVcxd65FhJEaWf/qg0zPSKEtfZlTw
 uqbHoQYX1d4AG1cY1euKFuPCNHxMnwoepU9VNHde/9IGz0e9M6dOd6+p2TIZXKPqsQ+hEx5R1nq
 m7n93DCKgUFbpr4oP4Toe//gE7F10fRWZuWElhjMSkHSiG1jgZePgNwVmdbLZ5bfsTLHVkFzJjA
 JP6fNKQtAkH5wnzzUnMFk4j8Rzju2vWzLirXh7mK6brHDozfp8zMnSfIt6Wir7Djsbpz1Aod+ny
 jErz/bqmnRpeRv44VgJJB1FlaL6tOOjr1+up+9/dtrJv4eIvt9qC/3GUWAqSgK5PZKuPsH/1XBu
 K7fYKkIHBXG0GupnTzOWn+LZ9lUB2+dHP6NSLYzvHisXOtRck3KGQ7nTxYeifRQ8exCpoIwMx5j
 23Ofhlyg7/jAGeDZYUWX49Aljau+rphMWMM88UK1BHZooHcZqvJjpBieSDLBKtPIczdpw3ofemK
 hA56Xmz9wY9z1JvGZoOB5XCEiFdhqJ+gZJartEWL8UkcMPrl6k8O2qfjnRqBqINZ3K1K4TjCuna
 ETAyEiVqsHWc=
X-Received: by 2002:a05:7022:b182:20b0:1b5:227:7d1f with SMTP id
 a92af1059eb24-1be979380e0mr2242776c88.11.1797607427255; 
 Fri, 18 Dec 2026 07:23:47 -0800 (PST)
Received: from LAPTOP-Q25P4FKT.ctc ([2001:19f0:b800:1f27:5400:4ff:fe92:3192])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841d8409sm25899038c88.12.2026.12.18.07.23.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 07:23:46 -0800 (PST)
From: Jin Qi <kingjinqi729@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-stable@nongnu.org
Subject: [PATCH v2] hw/intc/arm_gicv3: Fix out-of-bounds access on LPI EOI
Date: Fri, 18 Dec 2026 23:23:38 +0800
Message-ID: <179760741870.31544.2172648753041412259@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::122a;
 envelope-from=kingjinqi729@gmail.com; helo=mail-dl1-x122a.google.com
X-Spam_score_int: -7
X-Spam_score: -0.8
X-Spam_bar: /
X-Spam_report: (-0.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, FREEMAIL_REPLY=1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 18 Dec 2026 10:49:46 -0500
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

icc_deactivate_irq() treats every irq >=3D GIC_INTERNAL as an SPI and
indexes the distributor's per-interrupt arrays with it.  Those arrays
(gicd_irouter_target, gicd_ipriority and the GICD_ISACTIVER bitmap)
only cover GICV3_MAXIRQ (1020) interrupts, while an LPI intid is
>=3D GICV3_LPI_INTID_START (8192).

Commit 17fb5e36aab ("hw/intc: GICv3 redistributor ITS processing")
allowed LPI intids through the bounds check in icc_eoir_write(),
relying on icc_activate_irq() to handle them.  The deactivation path
has no LPI case: icc_deactivate_irq() passes the LPI intid to
gicv3_gicd_active_clear() and gicv3_update(), which write and read out
of bounds and finally dereference a garbage gicd_irouter_target[]
pointer in gicv3_get_priority(), crashing QEMU with SIGSEGV.

A guest may legitimately write an LPI intid to ICC_EOIR1_EL1, since
ICC_IAR1_EL1 can return an LPI intid.  Under TCG this happens when
LPIs are enabled (the virt machine sets has-lpi when it has an ITS).

Add the missing LPI branch to icc_deactivate_irq(): the active state
of an LPI is not tracked in the distributor's GICD_ISACTIVER bitmap,
so there is nothing to clear there.  Add an assert to
gicv3_update_noirqset() that its range stays within GICV3_MAXIRQ.

Fixes: 17fb5e36aab ("hw/intc: GICv3 redistributor ITS processing")
Cc: qemu-stable@nongnu.org
Signed-off-by: Jin Qi <kingjinqi729@gmail.com>
---
v2:
 - Replace the "defensive" bounds check in gicv3_update_noirqset() with
   an assert, and drop the verbose comments.
 - Remove the comment-only else branch from icc_deactivate_irq().
 - Send from my Gmail address: my previous posting from jinvas@126.com
   did not reach the list (126.com could not deliver to nongnu.org).

 hw/intc/arm_gicv3.c       | 1 +
 hw/intc/arm_gicv3_cpuif.c | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/hw/intc/arm_gicv3.c b/hw/intc/arm_gicv3.c
index e93c1df..0fe70ab 100644
--- a/hw/intc/arm_gicv3.c
+++ b/hw/intc/arm_gicv3.c
@@ -263,6 +263,7 @@ static void gicv3_update_noirqset(GICv3State *s, int star=
t, int len)
=20
     assert(start >=3D GIC_INTERNAL);
     assert(len > 0);
+    assert(start + len <=3D GICV3_MAXIRQ);
=20
     for (i =3D 0; i < s->num_cpu; i++) {
         s->cpu[i].seenbetter =3D false;
diff --git a/hw/intc/arm_gicv3_cpuif.c b/hw/intc/arm_gicv3_cpuif.c
index 02e1e7c..0fd1a4c 100644
--- a/hw/intc/arm_gicv3_cpuif.c
+++ b/hw/intc/arm_gicv3_cpuif.c
@@ -1439,7 +1439,7 @@ static void icc_deactivate_irq(GICv3CPUState *cs, int i=
rq)
     if (irq < GIC_INTERNAL) {
         cs->gicr_iactiver0 =3D deposit32(cs->gicr_iactiver0, irq, 1, 0);
         gicv3_redist_update(cs);
-    } else {
+    } else if (irq < GICV3_LPI_INTID_START) {
         gicv3_gicd_active_clear(cs->gic, irq);
         gicv3_update(cs->gic, irq, 1);
     }
--=20
2.28.0.windows.1


