Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B4C606A325
	for <qemu-devel@archiver.kernel.org>; Sun, 29 Nov 2026 07:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIzre76j
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXZk5-0004zV-L0; Sun, 29 Nov 2026 02:54:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXZk5-0004zH-29
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 02:54:37 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXZk3-0008Ae-7Y
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 02:54:36 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8ca6a12efd9so3418871b3a.1
 for <qemu-devel@nongnu.org>; Sat, 28 Nov 2026 23:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795938872; x=1796543672; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1yS/pXx2hfWnlmrevAZLAptTpupzxtseZOF2ozM5nE4=;
 b=kIzre76jnvgdWAKfsWw/e61gu8hhmd5aYlJWkqsGCvqYwKcwBhdgcTt7nD3XrGHUDB
 pGZ/DU4cw46K1LrS3mPPALtRQi8xLqwp1tMyQhefJJwU1NrjUfKzykxlah34Q3YI/rlu
 DGwe/0b0TVw/FqONQAEq74L1L+w3BqLGnROZf447xqg0XexfFcLwqkBs+SiCo/ZHyOBK
 N37QSf+0Ca3ofJUxmHl4odGQr4JIeJrqDyMDGfL4LRVdAbh+JDEiyE3mQ2vD0qMSLkCh
 rrnSi4zQtuj/i1PmgBMN2SDqzapjur3KZ/harGRF05CkfdM+9/8XQ3DmZ8Hk0uq99459
 AmXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795938872; x=1796543672;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=1yS/pXx2hfWnlmrevAZLAptTpupzxtseZOF2ozM5nE4=;
 b=P+q/60pxwLu0xDneRmDLFczSB/Xx0P/SCGbMvAR+5XbHzNwp+UlgTVgNtULp4qQnvg
 apb0jKTdw0MMGPrBe848nw1B3PazJofmMvg/d/t9KUKg3Bjsc8NTt0d5BB1F94s65MGx
 me9g2SIT1z5DT+kPqtbclzuPpU+z5V3NK8NAAKrv5RW4VizyShVuL3Uvj27TY3UDiPvP
 ectMrPTfDFb4vj0FY/gcvQZoEtrZQFy5uNEjrNRgibtV33q8v3XG70NAbN4RH4YJ/lwZ
 fWsXk/ipytre/S9oPa1daTkLkg3+qx8A7S8RPgTLtNgr1mTe9Dea5R3/qwsz53zOLXxF
 OT5A==
X-Gm-Message-State: APuU4Z93TV0CPk+Z0976L4gnGbf8ZSVWytaE6bWp+Ss0p6fBota9ENlx
 8X4ai1qDY4ywCEQ9qW8s3Gog85DgWc3UQaKRdYC4bUHyyTuLm5woaMus
X-Gm-Gg: AZFdTZdvpQYtZwpUw9Hs/Mnnvf6LRD4a8L8o4JIaoGg8A9KUd7ShBGaCtbuUq4Mf+2J
 sqOPWSrljAvmZDG8yuxW+mVQAN8NgU5WkLNiwigHVrZvOTVRRFCY3kI8slgx5+vKt8WSLAWiiXo
 7BLxGSWbG8riXlep+1OL3jtMIs+1UahZIPoc5IJD194gGm9JdVoAeG+yD2o11Lbsr9PYP68odxO
 ut1+KD3ao5gkVXOO2MiBm1yqMXFfMA6ura0+KeVcPEk3xo6EWkACYOGry4QzzE38HXBtWRJNCt+
 qNfWlkV6LdNp4Sucu6/+ZJfsfXyS10/iHbgt5jMHLAdq++4qO+PMUWPMlKWwYtUgDAIinLhhfne
 4LR7S5Nn9UwJhZAcOmUH+TAXfR2lasnTRRL70r4hKZC+vESBAVQTJ8v2II7hf6/DFMc2PTkTjhZ
 c+1nRRYsBmDwkETAdhc6v3ctXOTK5mExa5+Vo2nUu0H/a0VkTuajJWSbanJUmpJcU+yjYw9paNz
 OYVbF7Udpj1T56610sawQFyEddq3PKU34FfU3ACQfoerIWjXuI3Dk1wAFTS6xMydz0q8fKkncCZ
 sgtj5V6Gtq3kXp/jgt4N76bqHKv+lOPJesZ5MYrvwq8TJbE1uY5m3EysjUzbgH2JNeBWN5W2/b2
 9BG7KaAaJlksLHVMx8ndqBTVHcMQjehI=
X-Received: by 2002:a05:6a20:2451:b0:3eb:a7b1:70aa with SMTP id
 adf61e73a8af0-4014dd60248mr27996968637.70.1795938872481; 
 Sat, 28 Nov 2026 23:54:32 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c873c1e2f3sm15027454b3a.54.2026.11.28.23.54.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 23:54:31 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Sun, 29 Nov 2026 07:54:24 +0000
Subject: [PATCH] hw/cxl/switch-mailbox-cci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261129-cxl-resettable-v1-1-590dac4d72fa@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrA2YEAP2KuLCxL91iqhk0iKId
 zfq8lu8t5MgMoRexU4RfxZe5gxdFhTGfv5A8ZBNpjJOa9OosE0qQpBS7yeoYCtvnTWuqUE5WiP
 evN3DtnssP/9FSNeFjuMEUFVkI3IAAAA=
X-Change-ID: 20261129-cxl-resettable-c40b4642695e
To: qemu-devel@nongnu.org
Cc: Jonathan Cameron <jic23@kernel.org>, Junjie Cao <junjie.cao@linux.dev>, 
 Anisa Su <anisa.su@samsung.com>, linux-cxl@vger.kernel.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42d.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the three-phase ResettableClass interface by setting phases.hold directly, as TYPE_PCI_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/cxl/switch-mailbox-cci.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/cxl/switch-mailbox-cci.c b/hw/cxl/switch-mailbox-cci.c
index 5ba587b..9f99c23 100644
--- a/hw/cxl/switch-mailbox-cci.c
+++ b/hw/cxl/switch-mailbox-cci.c
@@ -19,9 +19,9 @@
 
 #define CXL_SWCCI_MSIX_MBOX 3
 
-static void cswmbcci_reset(DeviceState *dev)
+static void cswmbcci_reset_hold(Object *obj, ResetType type)
 {
-    CSWMBCCIDev *cswmb = CXL_SWITCH_MAILBOX_CCI(dev);
+    CSWMBCCIDev *cswmb = CXL_SWITCH_MAILBOX_CCI(obj);
     cxl_device_register_init_swcci(cswmb, CXL_SWCCI_MSIX_MBOX);
 }
 
@@ -76,6 +76,7 @@ static void cswmbcci_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
     PCIDeviceClass *pc = PCI_DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     pc->realize = cswbcci_realize;
     pc->exit = cswmbcci_exit;
@@ -90,7 +91,7 @@ static void cswmbcci_class_init(ObjectClass *oc, const void *data)
     pc->device_id = 0xa123;
     pc->revision = 0;
     dc->desc = "CXL Switch Mailbox CCI";
-    device_class_set_legacy_reset(dc, cswmbcci_reset);
+    rc->phases.hold = cswmbcci_reset_hold;
     device_class_set_props(dc, cxl_switch_cci_props);
 }
 

---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261129-cxl-resettable-c40b4642695e

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


