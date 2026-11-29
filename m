Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE7D6606A31C
	for <qemu-devel@archiver.kernel.org>; Sun, 29 Nov 2026 08:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zl0ay3Yi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXa57-00021X-7s; Sun, 29 Nov 2026 03:16:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXa4d-00020A-V7
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 03:16:09 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXa4b-0002OH-V9
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 03:15:51 -0500
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f048476ab9so65506505ad.0
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 00:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795940148; x=1796544948; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=SKTWxCz98yTGIUHSmCkPsYwHazURNB+/wviiu6rvzmg=;
 b=Zl0ay3YiF8U5fu/rBnFGKTv8y3tXQuy/S20opeq0JB80IlLDECb/lALlbG5uK2a+FD
 aL9q/i7fT3eTDOF7WHR2X7cyUpaQGh7uK+BDVFJgH8qoy0HBIaN8AMdN0MCRuNANewm3
 INaepuWALOkx13SYsz3/IzUQs7LIjbJgCCL1eGMFddxwc7flEh4aWP/mkGrlTQK/nJEf
 wkEf3qOZEYwa1CR+h7jr4T+j8liUNm0ectG4XEWkgYXK5aqk6jZPp6k7Wp2xF/zZgoN9
 VQvsJSMCihxFayae/nfOx3lBjlabNvgYJr25GgfQEVu1H4hTLD+luYlAWQ6zw9u9xSl4
 JLHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795940148; x=1796544948;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=SKTWxCz98yTGIUHSmCkPsYwHazURNB+/wviiu6rvzmg=;
 b=BMdWVAR6VSqxyqhFqmFkTUxO0wc6yn7gYEm5uYnYojiltgkrtTkllprYNjhH4EcDvK
 FGVcpIciNx9QV1Qen3UKwuqKaFJKVD/rWU1Y0WjvdggVENNMz8QShoRs7yDUURYBfGbZ
 lV6we1tcUnvbQvFl7rhBFjaR1+YWJoGGT0jYXvOJ6wrvHIP50zWgestXvFdfXN2T8lmv
 Y39u46JlCkWV91gh84xovH3/Bir6uCT8uyVIN8kn65N1dSd9bwSGzTYYuH2sjZBLENRK
 3EnlNlEoZFYmMZhdgh43f66kmBsUhU/XMxgOQKsMrRdBUnrQfdo3no+1+T6tBlBFVZ7e
 CjlQ==
X-Gm-Message-State: APuU4Z9vUltWS4KurfhIRuQXCgg4K/lgnTxnAXeKY7KPyHZvW2EcUgpv
 OVNPBBfmpRKqCZzxbUBFwbl5qu7Wn6BmNe5u75sYWzO72cU7brn1F9OL
X-Gm-Gg: AZFdTZfZYEICVqc9YrUkRrV2JpqSD9QE8QJ75rxfsCFKGZuAMpHp8uByZ2RrgSkLGdo
 ZsYnda6Dq2S//phKUtOcSLUcG20wxt+1X59Jdu11iMHyrSlauceejGvYjLMAmXbHWjFHPvrMDS9
 3NVEAEbzBwD/oVzITxdnb6wBc86CmHVRXtDzpst0Stwe70KGeqI4hUdchFA5BN6VZq1zrfxDPAn
 TN+XQOy9Ii0rDV4huO/N+sFl1vIchvpklQ/Om4L9Wp9DckXA6Uoq39i+2NflZGIHHZts4+x7iQe
 r3HuBCejc0mXyem1pcTml+gDrGvRKfjv+DLoLo2lvGXqvMIjBGKx91LDgnG4ox5G+O3eRk0/pWW
 HEJTIbeTDekbBS2oFbdaTenxDTZ8GNaI2lqtzmBtNoxT1ULwUVFVd50dHn/9C3TTr0NCwnKXG47
 VBOnFvpq5o6JKDCY1EW1rtXcwmS6zzYLpTUXJ3RWcAOny7ur4fmmtuiA1y8TeXlua8PJ+ia9NAw
 nHcN7Qzvm+tHQyQNKd8sA0mRrliuYran0XUU+eOIkp7UyeEgJ8KXVDpAioUect+yBrDy1pQAfk9
 5gCMSttNtgUdLhJULkQjn/Vjiwv9ghFb9p97sGwKy0t07QwRmtjzBdd6X2xUBTK2PtNmkvhct0p
 +wlbAykBaTf+trRBZH7nKlXye/Sb1TNPxlyMu6niKjxUU9CACO16V
X-Received: by 2002:a17:90b:3ec3:b0:3b5:2cc8:23a0 with SMTP id
 98e67ed59e1d1-3b52cc823f9mr9583371a91.41.1795940147614; 
 Sun, 29 Nov 2026 00:15:47 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d135e9sm49356920a91.4.2026.11.29.00.15.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 00:15:47 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Sun, 29 Nov 2026 08:15:46 +0000
Subject: [PATCH] hw/nvme/ctrl: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261129-nvme-resettable-v1-1-55f35dad862d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrBvoBBLUq5Qu1P7qFJtKJkpBv
 LupLr/FexspokCpLjaKWEXlGzL4VlA3NmGAkVc22bv1zLYyYf3ARChSatoJpmTPrnTeO4ByNUf
 08juPj+dlXdo3uvTf0L4f2yfYMXMAAAA=
X-Change-ID: 20261129-nvme-resettable-8161585665ee
To: qemu-devel@nongnu.org
Cc: Keith Busch <kbusch@kernel.org>, Klaus Jensen <its@irrelevant.dk>, 
 Jesper Devantier <foss@defmacro.it>, qemu-block@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x631.google.com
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
 hw/nvme/ctrl.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/nvme/ctrl.c b/hw/nvme/ctrl.c
index 5755aad..4892b1f 100644
--- a/hw/nvme/ctrl.c
+++ b/hw/nvme/ctrl.c
@@ -9903,10 +9903,9 @@ static void nvme_set_smart_warning(Object *obj, Visitor *v, const char *name,
     }
 }
 
-static void nvme_pci_reset(DeviceState *qdev)
+static void nvme_pci_reset_hold(Object *obj, ResetType type)
 {
-    PCIDevice *pci_dev = PCI_DEVICE(qdev);
-    NvmeCtrl *n = NVME(pci_dev);
+    NvmeCtrl *n = NVME(obj);
 
     trace_pci_nvme_pci_reset();
     nvme_ctrl_reset(n, NVME_RESET_FUNCTION);
@@ -10630,6 +10629,7 @@ static void nvme_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
     PCIDeviceClass *pc = PCI_DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     pc->realize = nvme_realize;
     pc->config_write = nvme_pci_write_config;
@@ -10642,7 +10642,7 @@ static void nvme_class_init(ObjectClass *oc, const void *data)
     dc->desc = "Non-Volatile Memory Express";
     device_class_set_props(dc, nvme_props);
     dc->vmsd = &nvme_vmstate;
-    device_class_set_legacy_reset(dc, nvme_pci_reset);
+    rc->phases.hold = nvme_pci_reset_hold;
 }
 
 static void nvme_instance_init(Object *obj)

---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261129-nvme-resettable-8161585665ee

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


