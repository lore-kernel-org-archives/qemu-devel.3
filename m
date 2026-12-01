Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F05A606A6BD
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xYHS+75W
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQbf-0007PZ-3j; Tue, 01 Dec 2026 11:21:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYQbd-0007PE-N4
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:21:25 -0500
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYQbb-0007Vb-D7
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:21:25 -0500
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3b59bcb3301so785491a91.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 08:21:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796142074; x=1796746874; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Xj2rgoTIGD5OxV9IcKDSMueLgLJMsV/xEF6+h015QF4=;
 b=xYHS+75WHTs5ZV7tED9wQIeuriOMFgPA+x/lcCN2O33/t23Pzb6J9miqrukEW03XoU
 IP8hHUoMo9l2vVrpisXbE3mI/iBZGeKGj7EfOvVSvGm7VKjrCs1ftIWQwqY6ZZzV65GG
 LmXJQbDBjkq3p8C806Xy2I1Qj5262yZnym++Nu0Gg4BjDLOxaZuBzoJtcQc6Tpf6NPKU
 r11YVxR0IZCB/YoIbMbxQlEFaCWGdoT5mS6xcTP2LxXYIUbZBw1mwNvGmcidpX97psZy
 jMo1unsWGpVWvd1u/bQjCleQ9cBWqPNBOF/YWu9xU3q1Jt+bk+a200RGa6F6qestHU9M
 EyUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796142074; x=1796746874;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Xj2rgoTIGD5OxV9IcKDSMueLgLJMsV/xEF6+h015QF4=;
 b=aSMxEj55bX3iq30M+9tw0lgzocz1nBAHK1U19/CHOfLdlOECTb5dN6DHKIDyHRreIx
 QLJs05M8lG1QxCG1coR2VpMrKMoGYhIn1UTZv5xvD7ZYe2YFZBfCbhhL99os/5WAHPG/
 3Sk9iGOn/sxz/rM+aNu+dSArLJ11uGYH+hIEJ66yWlHl+vKvy0kkZ4jN6NhObvMl7Gkh
 F+Ygbj6hv4sWRfYYuWzKFo169Q8G12i7uuE80b8tDWAqY4FHEf4tQM/cnLRq2l2Uw6W/
 d42tOB0tCYGHwrOgcQ3N9pDTHlI8z4QjgD9OuEACNmO7zjebCkhx171a4SCZFANjKKpy
 FVRg==
X-Gm-Message-State: APuU4Z+ZVdEuDUkt7y1XrdlMkbo9XvpnpTCu6RjE61gu8YjWuMu7iHUr
 J7xoB5Iu+5AXayjQnu/eAP6qXmtVEtr/RFJ3xcluyHTXxNie16TE1NAZ2oITdW/H
X-Gm-Gg: AZFdTZejMSGqccurm0aTWiwJh9SD5mPEFTgrlImlvXx9tSfXLjE6B8uxvu5ZISIigTJ
 l4g5UgJZnhT+0EAwQEUyDDXv2Fd/ujUxFB/Nb46CEZAoCkQpoPrrDr5zE2tyJ4OoL6ycCf3NvBl
 3QcaITDEjo2d7dmdg+ukBwFZT4TxRYRO8wB9BiWk73x78p5ogh/ytqkS3Ht3S9djNm2a4iwKYUX
 IGacBBdlEI2GnycoZwLQJ1hFCirEgqW0Tz6C0ebLYml5pHB2d/cb/CAlbk1sl9vjBDSCFQoh2hI
 sftgETz+hiLgm2o0aALcbqZ76lRGjs15e5jEUZhX2QknfVQzbuVJ51yKU/sUqST77ZQ1Bt0krUO
 LZqpZDeIq8kZ0e/R2xbsO74GeKdn1fFxm5e6E63hyZSxmRz+sFDSHQXkJCrel05su94Sj/uiPkv
 o9Xz1Dv84Jl1hqH+0GIxeXqTOudtxqs5tJuJtko3MUlMXXayNLVit3Myw2bA67X1a22MpuCbtxN
 88ZfIIdDvNMOApktGU23HnTfnZ+YoBTZucQgvPmQFAOBqxh5lZAtNR5MDldmj9X3PrPsl/5lFIK
 rkAeBtbuTn705QGobHfkkU485PYUYvg/Ka5Z2iryP8RYMs2QUNcSNTM66nbriyRv0Y+6R8ZVOT+
 BuyT1LfGeGAVE/CGuOeuztYz5UwNnk6UCQzQZDAcvL6KoP/L2nmlm
X-Received: by 2002:a17:90b:3f0f:b0:3b0:9409:6969 with SMTP id
 98e67ed59e1d1-3b41c90813cmr31254600a91.19.1796142074384; 
 Tue, 01 Dec 2026 08:21:14 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b2156c2sm26824007a91.0.2026.12.01.08.21.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:21:13 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 16:21:13 +0000
Subject: [PATCH] hw/sparc/sun4m_iommu: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-sparc-iommu-resettable-v1-1-a0260aa7f699@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMPQ7CMAxA4atUnrGUZKBVr1IxJI4BV/2TnSKkq
 ncnwPgN7x1grMIGfXOA8ktM1qXCXxqgZ1wejJKrIbhw9cF5tC0qoazzvKOycSkxTYw5dy253Dp
 KHdR4U77L+zcebn/bnkam8r3BeX4AOIUL9XoAAAA=
X-Change-ID: 20261201-sparc-iommu-resettable-dd87c0d70cb8
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Artyom Tarasenko <atar4qemu@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1036;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1036.google.com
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
iommu_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sparc/sun4m_iommu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/sparc/sun4m_iommu.c b/hw/sparc/sun4m_iommu.c
index 1534445..95d2890 100644
--- a/hw/sparc/sun4m_iommu.c
+++ b/hw/sparc/sun4m_iommu.c
@@ -338,9 +338,9 @@ static const VMStateDescription vmstate_iommu = {
     }
 };
 
-static void iommu_reset(DeviceState *d)
+static void iommu_reset_hold(Object *obj, ResetType type)
 {
-    IOMMUState *s = SUN4M_IOMMU(d);
+    IOMMUState *s = SUN4M_IOMMU(obj);
 
     memset(s->regs, 0, IOMMU_NREGS * 4);
     s->iostart = 0;
@@ -376,8 +376,9 @@ static const Property iommu_properties[] = {
 static void iommu_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, iommu_reset);
+    rc->phases.hold = iommu_reset_hold;
     dc->realize = iommu_realize;
     dc->vmsd = &vmstate_iommu;
     device_class_set_props(dc, iommu_properties);

---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261201-sparc-iommu-resettable-dd87c0d70cb8

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


