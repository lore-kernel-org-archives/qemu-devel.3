Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD96606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icXa4rVq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYqbH-0007wP-Hq; Wed, 02 Dec 2026 15:06:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYqbF-0007vj-Q2
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:06:45 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYqbE-0000yX-88
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:06:45 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f0481b35c9so81581975ad.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796242003; x=1796846803; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CvkxIaT1SXRt/ih7rN18FbGZ3G2Djyjc/aLqn8Jwie0=;
 b=icXa4rVq5gdnRPuMl6tRNTi1d5xp4x3zZJ/RW58EyOiYrp2IcIvlikX9aeC2e3m3SD
 Lj9qmGi1rl4agbafgDBCl6dvHDsw/E2CvQhRtSK/tLORugxAzIFsDi8Adl3eBd4QrmaN
 1oOCY6HSH0+eaV/QpRQo9RhB6a5yPCEH6ion/YknH9gHTg8w0qmjV+PoHPiQk1E5/u3h
 VpjC025FAr7jRvUgO+GJJmn2uv61f7mDr835ZepCLdPozx/nxFPK1hGw/cdAANMvA8Mx
 FIBXqLSUKqn8zSvj4XPa3kBZCYHkBgAcFpWL9GetSFYdaeht60KUrsmTVdDNFJUMelJJ
 Y5QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796242003; x=1796846803;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CvkxIaT1SXRt/ih7rN18FbGZ3G2Djyjc/aLqn8Jwie0=;
 b=WYVVBE9ZFMVPLqzaLBwRBteNd9YmdSq4ZN/3ERWvA4lgSbvN8KzDEZJBMMB6IRmWXk
 6scyNxSm9pxd2ISt4tbTw7931wXYF2zUUU/eEQztf50Ujv0BdAoL725dhfkaX+2IjRJA
 geL7MPtkcIG37vDtE8A1b6U6s/tewD+Oa5q1VMiu2OayaoYnlcEoltladTAkFiqFokg9
 aTM45190pI4l0F9MNOQRtvjU4M3Z/EKrhpGwq9MGluKqjwMtsxoB0YzriwiA0wWY1hjv
 XyLePjrjkDROYWcw0RmGmSxYTeRGQJQeGmwuYjyCNvhYZKT81b424qQC9A8BdS+UKcAS
 sruQ==
X-Gm-Message-State: APuU4Z+Ox1BTpG0LP/jSdcsBuVRc0akA+wUYbllk8JDQwnTbKY5gwHGA
 X0ssZhGm9VkaCOed6swJfksvafR5CFw64n7WZ7rU+5N2bAVEKSLwMFlDQ6+l/rlD
X-Gm-Gg: AZFdTZfnBVhq1dh/Mrm/JDNBE4BMTQ2YNSU7CTd4W3z4YCSQtXxcGwCfpDaY5FxhQ38
 FTRgqfMlD2UuWXSYwbXLXj2hSRlkLeos9LMSEyy3PR+if9ocvikDyPC5IxXVRK/stp/xuKHNoU5
 somt2gPjn1OhZqK1ExYolvTh/1QOis0PSfMXTvRNw2eE5a2lVmyiGk4C27nmGr8f/2PXzClj3QS
 z0Ch1l6hwrtTUA6jsva7/PxRBR+/JnTypY5BQs9Qgj6lUaT+nONe/7n2ORLZ9q0K6Dcut5G3Mql
 LuSOWMPUyeVjEwVQY0+U8DkkBONDgW4DSmkIyO0TXi3SIeBCYDxG0rey/cobiK8VPxrCOq329B+
 pRRQdfF26QkomkFAXX7Eajjp5fyKTpNDS+hSCkwfs1Dtvi9aspkG+XAEUcB3BBgqt35q7n90tSV
 oj4cms8R/NztgpOWujtsV5Tm8MBa3pNUnXr8a6eS6UT2vX14d6dAWZnLaQSTalH0bZeDxdpc6Si
 S6WGer9XIRXaUY0dCSwNdAYLRNzCw6wQHCcxzHSR//43yeLvRTr/A4mYyz113eBA5z+OvC5xgEy
 FdwxPXI2X0DYFBPwwrlYLgQZe7KuWZuJ5K4izfM2vXqWzTkltQ2BVAZSWa8uZHsQ6wqlb7n4znw
 ZqUpoAC7ywPcT43LL54Xsp4vlCAA7Z+U=
X-Received: by 2002:a17:903:41c2:b0:2e9:3dd0:c7d with SMTP id
 d9443c01a7336-2f03f1d86f4mr404027975ad.20.1796242002588; 
 Wed, 02 Dec 2026 12:06:42 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f15f6c27cfsm38365485ad.35.2026.12.02.12.06.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:06:41 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:06:39 +0000
Subject: [PATCH 5/5] hw/net/can/xlnx-versal-canfd: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-can-resettable-v1-5-dbfd4515c57f@gmail.com>
References: <20261202-can-resettable-v1-0-dbfd4515c57f@gmail.com>
In-Reply-To: <20261202-can-resettable-v1-0-dbfd4515c57f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Pavel Pisa <pisa@cmp.felk.cvut.cz>, 
 Francisco Iglesias <francisco.iglesias@amd.com>, 
 Vikram Garhwal <vgarhw@gmail.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62a.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
canfd_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/can/xlnx-versal-canfd.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/net/can/xlnx-versal-canfd.c b/hw/net/can/xlnx-versal-canfd.c
index 4a7cdc3..339d1ca 100644
--- a/hw/net/can/xlnx-versal-canfd.c
+++ b/hw/net/can/xlnx-versal-canfd.c
@@ -1766,9 +1766,9 @@ static const MemoryRegionOps canfd_regs_ops = {
     },
 };
 
-static void canfd_reset(DeviceState *dev)
+static void canfd_reset_hold(Object *obj, ResetType type)
 {
-    XlnxVersalCANFDState *s = XILINX_CANFD(dev);
+    XlnxVersalCANFDState *s = XILINX_CANFD(obj);
     unsigned int i;
 
     for (i = 0; i < ARRAY_SIZE(s->reg_info); ++i) {
@@ -1918,8 +1918,9 @@ static const Property canfd_core_properties[] = {
 static void canfd_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, canfd_reset);
+    rc->phases.hold = canfd_reset_hold;
     dc->realize = canfd_realize;
     device_class_set_props(dc, canfd_core_properties);
     dc->vmsd = &vmstate_canfd;

-- 
2.53.0


