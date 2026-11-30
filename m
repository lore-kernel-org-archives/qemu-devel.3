Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C097B606A329
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jCpRoAMm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY5MS-00045n-QB; Mon, 30 Nov 2026 12:40:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY5Lr-0003Ps-0m
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:39:43 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY5Lm-0005lk-B2
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:39:42 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b413997581so7459086a91.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796060374; x=1796665174; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rUCbY5Sy63M89651QAk2gOZrJoq4oQecivabZTNpLw0=;
 b=jCpRoAMmzlRjCwkFjPvnUIG5t8E7SUBoams/qBifjkjh0Bjv6/pyxPtN77GL3Yn1Kh
 npnqHagAQBgUHtW8pkykWuBiik8NTE2Ku7xIWo3ZU31HjoXZ0776wCpfFIlE27QP/9wy
 9p0QS4btcqInzU4J8vhAs9RW8t9RHoZzu32jkF9M+X9iSjbxfPvMzV86IpmcC7bS64n8
 TKhEfaBLmDRym5c2i0ynlDtXnw0okVl+Cfe0PmoQR5xZQw2VF0YhXpH2Fn+tf5iy230h
 vmocDkkrohxCHrJDeEcaRtF1QQJ7Ut/4EEhw+wsd/aN3kXXU64WDYu5hh1+zqNp93SK5
 f4BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796060374; x=1796665174;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rUCbY5Sy63M89651QAk2gOZrJoq4oQecivabZTNpLw0=;
 b=bYZESkB7H6fw8h6O/Jtg/h0267epe61IC6QWBZ37vAzc+JyXX1oaWEju8dDeLNeANp
 xLlglyNRw6PcDkgkoy0qFJCzqjKyBlZa92C1hFzlUlbpSNOm5xI6xZ9xb+xLDuHV0YdP
 OpIru1PL7FY1w0Q9LBJSVBNUCnMPcptu2ltdS5oGM1c8pexPOOhSdRISWCzXsxoIOB4v
 Gu7ZGNQyn7m35FNHOohV2L3hJ2D5QZJYC4+Sjh65wokbCRFqI+vo+AAMheMWZS+Kjqdy
 /1ZqJIpWt5/mYmg4n8HeyvjVspx472VJjjVaeO3cjAuPsOveGeMp0QgeBZ7PdKc+CAbd
 1CAw==
X-Gm-Message-State: APuU4Z9Icrr3tfYBHXSAevm2YHv4Oa5pw9w5nVNDoWkCU7caHihbpWAI
 n8gyzWiH+fEd5haBVDmTKW+MrQy+ZgQKw7dciy7l7l8mH6t+qEFyHmexKT95szjr
X-Gm-Gg: AZFdTZdtAmZ4RVRrbEJXyCjljD6fP26JAtqEhy5weEaSYqgilMq7ke9Ns7CTfMlYzZr
 BYGH59SfoiK5/WN6sYndUHOmnNfbfCnfTbsEGn6Ayeiwn5syVaA6oKHgb59JN327RtEBCIa75Wm
 6hos7WX1PpIDosKg3/Z2jpQ3GcdS9x8BHMewn8A1BxLrCfSbhutBaeiDORQsZWfhINrxNeAcUDz
 HVSkN7ZuTFTYHO7QS0LC3dLWVbgh59/u8QdymQRlJmAOCQkFMnNoqtbbpwxW9WyLvMK7CWO6w9H
 FpIg6CiKAXfxjUqhCXyPADZkSPOeueEjX8EL5SgFfykfjt1g7pNmsx5DKb5vM59S+eghFeoKImm
 +ScOFCCO5sw0b0MlzC7PDTEt6Rs+XT+sxvE8sul7yffNAw+oxXUPyJLiB+T1MHH/LnW8CfqmlLo
 29C1Eg3npxWXPdxW06c8Qov6WDzX+V9cxRllhpXOJVTOtzquKrk/QO33EocVZwaBYH15NZwLrE1
 uZjz7y/dYEOU69l8qmWAQiuZZUTaH/43zV84upFce3F0RihKXuL/j68cgQmMTdc5tU2BuMxgVuW
 xUcseBC19nbx3aRyLGuzd3jxmeAJ64DGvzrrIrPzzoDqEclZes0yMsvm6SgBCKr+PI1tfMYwVej
 FBLMiGuevRC6jc2nYJtC030aB4VM6+ec=
X-Received: by 2002:a17:90b:3b86:b0:3b3:fe22:2739 with SMTP id
 98e67ed59e1d1-3b41c9c34b5mr33623549a91.54.1796060373532; 
 Mon, 30 Nov 2026 09:39:33 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405ffa98esm56117068a91.17.2026.11.30.09.39.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:39:33 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 17:38:49 +0000
Subject: [PATCH 2/9] hw/ide/cmd646: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-ide-resettable-v1-2-b4601db78a8d@gmail.com>
References: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
In-Reply-To: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
To: qemu-devel@nongnu.org
Cc: John Snow <jsnow@redhat.com>, "Denis V. Lunev" <den@openvz.org>, 
 qemu-block@nongnu.org, BALATON Zoltan <balaton@eik.bme.hu>, 
 qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1030.google.com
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
cmd646_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ide/cmd646.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/hw/ide/cmd646.c b/hw/ide/cmd646.c
index 79ab65d..fdac78b 100644
--- a/hw/ide/cmd646.c
+++ b/hw/ide/cmd646.c
@@ -208,9 +208,9 @@ static void cmd646_set_irq(void *opaque, int channel, int level)
     cmd646_update_irq(pd);
 }
 
-static void cmd646_reset(DeviceState *dev)
+static void cmd646_reset_hold(Object *obj, ResetType type)
 {
-    PCIIDEState *d = PCI_IDE(dev);
+    PCIIDEState *d = PCI_IDE(obj);
     unsigned int i;
 
     for (i = 0; i < 2; i++) {
@@ -322,7 +322,7 @@ static void cmd646_ide_class_init(ObjectClass *klass, const void *data)
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, cmd646_reset);
+    RESETTABLE_CLASS(klass)->phases.hold = cmd646_reset_hold;
     dc->vmsd = &vmstate_ide_pci;
     k->realize = pci_cmd646_ide_realize;
     k->exit = pci_cmd646_ide_exitfn;

-- 
2.53.0


