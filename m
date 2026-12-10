Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 187CE606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=wei_zhang@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=il9E5HsN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbe2r-0007xS-5x; Thu, 10 Dec 2026 08:18:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wei_zhang@gmx.com>) id 1xbaIj-0002c1-Lo
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:18:57 -0500
Received: from mout.gmx.net ([212.227.15.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wei_zhang@gmx.com>) id 1xbaIh-0003FA-KP
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:18:57 -0500
DKIM2-Signature: i=1; m=1; t=1796894334; mf=PHdlaV96aGFuZ0BnbXguY29tPg==;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.com;
 s=s31663417:rsa-sha256:nICdRpIeFwQEjsfgYQ/f+fitY5nW
 7zR6bj4zouzqCCqcYyU9QfNIgPirRDxG7wmBXVjvH5yqP/8zHV4XNNCXbG1sdA77ugi4kY+MMVl
 m1b+ICWlodlc8dXEm6kAC5Jwo+1krPnM5N9fUCUGDjpA67EzPYUzTbZZmr6AohZlKARxz+e++4j
 relwpIAOuptFX/QPD6BoUPFEM61vX8ZJQ6Zh9WeFV/vm9R5I/YLPKhx+JLgmF1qBmCiqO1OVbj1
 fVX7pfuVlbMt9Sxl2VVAcnJvDWQLvzFYpIBokCCEY3XV4z6CagbgIMA+wCLfu8SrWPvsaOcIf6D
 HJ7gWrU5KdUoeg==;
Message-Instance: m=1; h=sha256: Gi3azBa1wU394t1q/86Ng9MAuSzwI0pAg1o1UKAlFW8=:
 tEYYy9L64zbUeeX5T8tjqfITqs1LCjpJhvWUer7f7k4=, sha512:
 JKV8PAZM72X1UZq44tM3PY+dPb0VtP5uzCDwGP8v1UZS/FONp5kRtpe4McxzAIchIwSukMDgAh+945+ORnyO0A==:
 GAY7NnNeGwgVHqViPoJeo/JmrSrKsWE2YJdGC7yhEpM5izkCzKxQWI75o/Cj1YeLMCgCen/Ns1RIodOPWmXMng==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
 s=s31663417; t=1796894328; x=1797499128; i=wei_zhang@gmx.com;
 bh=UNWFfjgENR/P6174s0VO83prVYwV1HD+PrBt14KcL6k=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
 Content-Type:Content-Transfer-Encoding:MIME-Version:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=il9E5HsNyBnNi4uao3vM9RQmo8yMTfBTQJR+mVl0MpOq52ZKxdYuzxxalRLx6xsx
 R+t0d7q2KwyO8MfPdSLh8DZea6x9qQH+8H+1qNp2oEA0xQ8UmPIh5TwOWulRmS7So
 LEVS/KlvHQyA753ZmAhM/yGityifF4fiFe2I/m396VfGsJG3caK5KSSf8+IIRPbYd
 7e6vKXuM2bzIMWopJMRSfwj3rkU72fQFNI/bXIId2C8w2J8bbQRGdRcsDl5994ifM
 vfpcx1LQLfdoRcYAcCaODeWqdnjeahps/bdFajBsSYg12eqrSH3oOs5Mpbl+1lgmp
 2tr5wwIHjqiVj6Y97w==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1MMXUD-1xtvxh2SrH-00TXAa; Thu, 10
 Dec 2026 10:18:48 +0100
From: Wei Zhang <wei_zhang@gmx.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org
Subject: [PATCH RESEND] hw/intc/arm_gicv3_redist: Fix LPI bounds check in
 gicv3_redist_mov_lpi()
Date: Thu, 10 Dec 2026 09:18:40 +0000
Message-ID: <20261210091840.5121-1-wei_zhang@gmx.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:XVkLA/P7ex5apdZ2bIGSvSOUkbPkNkEu/GYwems9Y6+jEgg0rkL
 ugZN6zoB99TfGZIjWNjiQFhjZ8aqQr4WcFHFcCl/chlSB3hLQd83+DSAE/oM/aBKf7B/o6/
 WlF8sigrgI3Z7xVOzR9xFiB9MHz3Uirdz56Mnu1rPGnfI3OMnlLEpBMpmS5caYasylVh9+4
 c72LaLWE9udrEt7h6sTRg==
UI-OutboundReport: notjunk:1;M01:P0:/pIeiKNyFvc=;hIuwAYoBJk8AOk0W3Pn9ecKdYBA
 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
 FdDvNTDm0YHpM8DvwGHRYuwj8ZsjzPBeHmQVw==
Received-SPF: pass client-ip=212.227.15.15; envelope-from=wei_zhang@gmx.com;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 10 Dec 2026 08:18:42 -0500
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pendt_size in gicv3_redist_mov_lpi() is computed as 1ULL << (idbits + 1),
which is already the upper bound on supported LPI INTIDs rather than a
byte count. Dividing irq by 8 before comparing against pendt_size
accepts out-of-range LPI IDs up to 8 * pendt_size - 1, causing ITS MOVI
to read and modify guest memory past the source and destination LPI
pending tables and signal out-of-range LPIs.

Reject INTIDs below GICV3_LPI_INTID_START or >=3D pendt_size, matching
gicv3_redist_lpi_pending().

Fixes: 961b4912c133 ("hw/intc/arm_gicv3_its: Implement MOVI")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5121
Signed-off-by: Wei Zhang <wei_zhang@gmx.com>
=2D--
Note: Resending from GMX because earlier attempts from 126.com timed
out against nongnu.org and never reached qemu-devel/qemu-arm.
Omitting direct maintainer Cc to avoid duplicate noise.

 hw/intc/arm_gicv3_redist.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/intc/arm_gicv3_redist.c b/hw/intc/arm_gicv3_redist.c
index 90b238f..0ec5a1f 100644
=2D-- a/hw/intc/arm_gicv3_redist.c
+++ b/hw/intc/arm_gicv3_redist.c
@@ -946,7 +946,7 @@ void gicv3_redist_mov_lpi(GICv3CPUState *src, GICv3CPU=
State *dest, int irq)
                  idbits);
=20
     pendt_size =3D 1ULL << (idbits + 1);
-    if ((irq / 8) >=3D pendt_size) {
+    if (irq < GICV3_LPI_INTID_START || (uint32_t)irq >=3D pendt_size) {
         return;
     }
=20

