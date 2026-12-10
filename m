Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A77606A32E
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=wei_zhang@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=eUTjgnFL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbe2q-0007sm-KG; Thu, 10 Dec 2026 08:18:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wei_zhang@gmx.com>) id 1xbaJ1-0002es-N7
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:19:17 -0500
Received: from mout.gmx.net ([212.227.15.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wei_zhang@gmx.com>) id 1xbaJ0-00046U-1t
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:19:15 -0500
DKIM2-Signature: i=1; m=1; t=1796894351; mf=PHdlaV96aGFuZ0BnbXguY29tPg==;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.com;
 s=s31663417:rsa-sha256:EqCaSxSjpacNuoZ/2VOn6UdPIhF/
 LuJwAEi1/4j5t5o3cWyvMHZbWdel1ISjD7/LsWn8oGNg/mY4Ml4ZB3irxr3/AerTN0qXitvTk7W
 mjhg7aZeCvcIXK7Pj+qiOnqJUFR1mx5mFzm0jqJi0NjG2wD3/FVsrMBegd8/nRxjRZ8FmO0mOQK
 Ytj2LC7mQ+oBhHAcANGaXAQ/hLDDyHQEyVpzMjovKPvbklw1zQekC1XJXw8vEADzsjfUBlA7j8s
 8Ag+VSzwVZskRYh3cjhPaVDYTBOnXA2nFFet89O7QqIuPxq2fLhdZBJRc+bd9kBWiLuT1P02nne
 1c9BQNrjrXHiWA==;
Message-Instance: m=1; h=sha256: S2QpSSGhak016IK5D8cqYXESw9UBj1PvBf3ROf/oudY=:
 t76joga8UlE94UHVrUuuWBnXkjDDZs76seVuM1dznXk=, sha512:
 Ei6Eb9J3MCOzI00Tu5zyXdxYs3L8/zrtKEicPKXlfZ+68jtEi0fMTqrk47HLMXdIxlNvigvb+KIdY45rp9NR9g==:
 5oQ13QGRs1AQFqe39roLgPjEISGsWzM3UxcU1UNmkZ/6O8odrcA/UaXmwDpeL1v3pCpMl547WntqvOiNhBYrKQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
 s=s31663417; t=1796894348; x=1797499148; i=wei_zhang@gmx.com;
 bh=55ZC8baVg/nKT5nL3XXedbbkgE6/ttJx/F7oJT8vhmg=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
 Content-Type:Content-Transfer-Encoding:MIME-Version:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=eUTjgnFLjqPbMUvjzEJ2NoAGe35+mAkHd5Ve8yr8pvRTNOrzZWrrnxU77/XrAfwF
 39f3cXKfO0HhLUxgse1wQrTcCtQOXGqXsF/1E6xsq+Z1jcMTnDqWttnVWK85fKGcD
 B3453j6wRznK8K8b0bShoYAS4vaNqkATx3dNc2OB9sbvWUaKGAuxZwoMEAMFGxu/W
 wu7NR32GGxiJe9WWNS/3xiGHFi6B4zseA3hEMzUZX1wPFWsdIDHbAULwxFEqT9YYp
 cgVti+6gU90s4N7vulBbjoJ+oUP7r5qDkhm3AaP1twFeBk61tjCxCPThKSQEP3d7W
 gh2RAw7kABQEkNadJA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1N63Ra-1yUck70bxQ-00wWk6; Thu, 10
 Dec 2026 10:19:07 +0100
From: Wei Zhang <wei_zhang@gmx.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org
Subject: [PATCH RESEND] target/arm: Update generic timer IRQ state in
 gt_timer_reset()
Date: Thu, 10 Dec 2026 09:18:40 +0000
Message-ID: <20261210091840.5122-1-wei_zhang@gmx.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:SYqpxpjaytwkjFGCWhmoZMHw8XS0pY0sxRZNQT1FBgrSGIDHkia
 kSK6ECUFddHJhbEMpNlcgAM58lJelu8vzSnvVxRK0k9jSnNgE7xS4iB2XL5dPldslLT9sn2
 Iap8QTTf3VbN9fy2e1dICnAZVxkJKrDYWwtcVq64vaSZKcX5faa5huxbmakYZCDL85nSWs+
 FIFx21QKaLRoFxABgOPAw==
UI-OutboundReport: notjunk:1;M01:P0:+xkaSahHuA0=;HOXaIEQoGfZklrAXZS9eEjxE17G
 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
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

When a CPU is warm-reset via PSCI CPU_OFF followed by CPU_ON while a
generic timer interrupt output is asserted, arm_cpu_reset_hold() zeroes
c14_timer[timeridx].ctl and invokes gt_timer_reset(), which cancels the
QEMU timer without updating the external GIC / GICv5 PPI line. Because
the GIC Redistributor is not reset on a single-PE warm reset, the
level-sensitive timer PPI remains asserted and pending with
CNTP_CTL_EL0.ENABLE =3D=3D 0.

Call gt_update_irq() under tcg_enabled() in gt_timer_reset() so the
timer interrupt line reflects the cleared control register.

Fixes: 55d284af8e31 ("target-arm: Implement the generic timer")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5122
Signed-off-by: Wei Zhang <wei_zhang@gmx.com>
=2D--
Note: Resending from GMX because earlier attempts from 126.com timed
out against nongnu.org and never reached qemu-devel/qemu-arm.
Omitting direct maintainer Cc to avoid duplicate noise.

 target/arm/helper.c |    3 +++
 1 file changed, 3 insertions(+)

diff --git a/target/arm/helper.c b/target/arm/helper.c
index 7ac21108..11a413ff 100644
=2D-- a/target/arm/helper.c
+++ b/target/arm/helper.c
@@ -1731,6 +1731,9 @@ static void gt_timer_reset(CPUARMState *env, const A=
RMCPRegInfo *ri,
     ARMCPU *cpu =3D env_archcpu(env);
=20
     timer_del(cpu->gt_timer[timeridx]);
+    if (tcg_enabled()) {
+        gt_update_irq(cpu, timeridx);
+    }
 }
=20
 static uint64_t gt_cnt_read(CPUARMState *env, const ARMCPRegInfo *ri)

