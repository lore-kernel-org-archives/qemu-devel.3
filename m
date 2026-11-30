Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62047606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJkOtGw+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY5Md-0004Ky-4s; Mon, 30 Nov 2026 12:40:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY5Lt-0003TS-AZ
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:39:46 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY5Lp-0005pH-D8
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:39:44 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b0ae87069dso4374749a91.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796060380; x=1796665180; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=C8N5KDX4Q3izB+ue3LU2VljW6y920/NaqaDeszv3pQc=;
 b=oJkOtGw+xYYwbYvIJTSW3uJcezCO6b24kAL7D/easP/Z9lT0uUTyLJZLHtrbE44jPt
 Etxw6FJIJ3BUuvQiqOSMJAHE3w+2rEPZW4W2MxQzTlXsWVVX5DgbdXMB7e9vpk68hzrB
 QuzNJOkZM88/AR+RmwyvPOL462X0yfnfc8BcXERaPHIEMa1CSv+dOUbSR/qdAftumQby
 uo3pMWAhQPkk98hKNc5jh4DZqby/4MZiXpfkLkCVwQgsdCqvgcAYQYvOnFyq1xNMWEKu
 xDo7IqVgjqoBtUJfHccENUHBc5AxUSOWYn3wjE7/WEY3la6GZxa6La2ulnBpE8j0jjvq
 sOcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796060380; x=1796665180;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=C8N5KDX4Q3izB+ue3LU2VljW6y920/NaqaDeszv3pQc=;
 b=1T6cyAquKAOMA14WF84WKH1Soe1YC9V6vBNIUC+vTIsuG7vR+I4YX4StYlcqN80IBD
 Q5M0lElFqHtufE2PLUFibPlEHMEFZY36Xu16u/agohcCs9qrGVVIFDAAxgHicGuJ7qUZ
 vUXCqrbfb6XS8v29jzCMIdrEslwPgCBg3AQbKJvEJJN+YWpDS+sHV1Fn+ff/6vNFopD/
 n1wNZaj7LvSLJMA1YP/67dAG9UXztNQUIruBHKR7PCgwiWsGlF63y7Qx0lmlpLnWz3hM
 cIvGtyZUaS+vp0ZHGVll4bK9f/hi27sJA8Q8sxMYqS3qpIlAm6tzZlFlM/u040LyIQqX
 Eerw==
X-Gm-Message-State: APuU4Z+F7TrrpmaByngIatyZYf4qWIo79KBILRx6ad+1dttwO4QJaOFU
 eE3XgJ9Gg36PQmOR2vEoO28u/idqaD2/dz2PKqIDSV+NBb/mv4n5q46lBl1qxmZe
X-Gm-Gg: AZFdTZezgwUTpg8OdwiFVXWaUgkwWxSCJPqd/hWTWqF1PA0cjk9bEOBQJYWEdMcqWrw
 EvAIK5tgeXMZHUEVpMOZbZleygeqY3uoTgydovTSN7UM1L4Dl0ubYt0inaouTgeUJ9ekfNEKq2i
 N/glULyM1OhUGuoVu/nLHX1GmMfmmK31KnJFmOWSRpc2EN4bSY7a7jOjIwUKQ+Tj0aZ5EJ4W/D1
 zloMxk9JnlAsPalhB7Z+44Cxj5ZgSO7Mn04wNsDX8HPRKsLzaUbAMy/E7dHoySyyQRcmIoj5Pse
 NzaGKksRrOr6DgZNy2nE+CEr0AAqZ63BPTG8REc7HaSlolz12i274nUBHkoXygng1hM2V8FpAAZ
 qwwpGZ16/zxTDlb/GAUp1Xmb6Po+UIzXc2n8n5/obwSrAi80bccu+Sblqf118Ys7Ca55qijeFrX
 S/wIubQsY+231bk8oFAmJZIsIZySAj5s0A1+0AzpwX8f0JTzjX6BkAt9ohuoH/JBbfR4v0/MesR
 ErICbt2zdBcjfOChhRkog6rFprULfV6AxyLhjlqf0xXsUlbXuHhKH2chcCSZGnliJzVwSeCCmy1
 UkSl4H2tAi20q+UNry2AlEpOuafJ9wuRPjSVhliDfPwoJrbykoLVKgCskQjWrZ1e7nsBwISY7Py
 j0HYvcNA/sijSbeDXIHbPyY2tFLFYDtE=
X-Received: by 2002:a17:90b:2f8c:b0:3ab:3437:554f with SMTP id
 98e67ed59e1d1-3b41c92a519mr33613046a91.29.1796060379864; 
 Mon, 30 Nov 2026 09:39:39 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405ffa98esm56117068a91.17.2026.11.30.09.39.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:39:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 17:38:54 +0000
Subject: [PATCH 7/9] hw/ide/piix: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-ide-resettable-v1-7-b4601db78a8d@gmail.com>
References: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
In-Reply-To: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
To: qemu-devel@nongnu.org
Cc: John Snow <jsnow@redhat.com>, "Denis V. Lunev" <den@openvz.org>, 
 qemu-block@nongnu.org, BALATON Zoltan <balaton@eik.bme.hu>, 
 qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1034.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the transitional device_class_set_legacy_reset() wrapper with
the ResettableClass interface by implementing the hold phase in
piix_ide_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ide/piix.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/ide/piix.c b/hw/ide/piix.c
index 9b7b5e9..e972896 100644
--- a/hw/ide/piix.c
+++ b/hw/ide/piix.c
@@ -103,9 +103,9 @@ static void bmdma_setup_bar(PCIIDEState *d)
     }
 }
 
-static void piix_ide_reset(DeviceState *dev)
+static void piix_ide_reset_hold(Object *obj, ResetType type)
 {
-    PCIIDEState *d = PCI_IDE(dev);
+    PCIIDEState *d = PCI_IDE(obj);
     PCIDevice *pd = PCI_DEVICE(d);
     uint8_t *pci_conf = pd->config;
     int i;
@@ -183,7 +183,7 @@ static void piix3_ide_class_init(ObjectClass *klass, const void *data)
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, piix_ide_reset);
+    RESETTABLE_CLASS(klass)->phases.hold = piix_ide_reset_hold;
     dc->vmsd = &vmstate_ide_pci;
     k->realize = pci_piix_ide_realize;
     k->exit = pci_piix_ide_exitfn;
@@ -207,7 +207,7 @@ static void piix4_ide_class_init(ObjectClass *klass, const void *data)
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, piix_ide_reset);
+    RESETTABLE_CLASS(klass)->phases.hold = piix_ide_reset_hold;
     dc->vmsd = &vmstate_ide_pci;
     k->realize = pci_piix_ide_realize;
     k->exit = pci_piix_ide_exitfn;

-- 
2.53.0


