Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDB3606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unjpldCF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYuMw-0003yx-Od; Wed, 02 Dec 2026 19:08:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuMN-0003lz-Aa
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:42 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuML-0006Uq-2l
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:38 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8c20d68c83fso215800b3a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796256454; x=1796861254; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7wC2zlhUviOlYzCm4HVUMRecLlt7PsFkB8QAlOKFa/I=;
 b=unjpldCFkoWMuAgIhyUJ95Cs+0zkrNk7X7aaHvNWiajCeZeG9IKe17NKgCJPt0D3sS
 L+1Bpl0iT0l+FhaukgDqV8MQPwIukynob2FuYIwtDvxTl9w+JP1dkCyHbtWBnOVPRVwE
 gRdSEW9Pl6XlrKL6XTHvZVR1ThWknXbq8YEZQcqFySDwhLkmvNmWckyiJdz8eA5jnFto
 UuKac5TmdHaYlD2FlOJoQO1DiX+f8egscCDpVhIJx1jMvaQTqTJgZXySNGfR9kbkJwIk
 hKQUla+b/OltrT9iwEMUTFxr3pYmK69lu3lzXwCj4EIw0jNMU/w/H55YpqgkyRPLZl90
 TT5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796256454; x=1796861254;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7wC2zlhUviOlYzCm4HVUMRecLlt7PsFkB8QAlOKFa/I=;
 b=MfFyUAIjLyGNtx0ISE42HHkk1yqmNihYkuRG3xhRP/gLMHEdcnXxjOjekVewccvfL1
 VIeecycma+uWwRenL1KEUISPK0de8su3wdaQPtUYikxhuFxymxuQYcsEEAI9Baop9MTc
 pt2rlzTL9jH6epoOwqDEMgGLlvmYhwcobNuTxaQ1VxWrdYzSF6F3W+NQu2TXLOtofqkb
 ARtmGHjC/iJbylV2ig7H5jtqUzxvzeRDbrXRTHAV+H2ng5zUtIhUmPU4aRf8Ig0K6cMU
 cgCuhjXnuQr5tTjuNm4y8Ahrsxq6ePtY+lKlwyflQFsrXF3Tjbh3wA4jcgWSXJhz8YL4
 wyaw==
X-Gm-Message-State: APuU4Z9ggbKtJbI7sZqydjt1QLTAyjoZvoqpQPYSXLOL6j5FB6So7Yy1
 MPUXYSAwWCdAf3/A5oNfOd3R4HYvnpCFEfFqGvbG/7cG+gBgZh02+qQ0pdNHWMjh
X-Gm-Gg: AZFdTZdkdwsmRaqGEiSmlnel10IXThGS50QxLUTa728wJ0xrKKp/uJW54vMTQj1h7Yd
 Hugt8pS7BtxIb3A6caV8L23abiZh2wsEnPDtdVBnm0yRgmE5Kw4knu9NKQxZ2CagEddVH6/pyMD
 0zJwiy7zkuwHFfN0hbYu5vpEP41GCOaSEzPqtEfJseLPctGv4lXCYkjL1zMgh60mfomYnNQAnEP
 PZLzt3rXBsSKHewBmLsgL/jRCG1FK+9u1Kd2RUXrdibdNKORhO2S2/BGEyp7IkGdhhZI7aZ/PEQ
 mV9JO0mj5pM7tt51G7AI/2ErrjwUhsnmBRXvuYFbVHMfWNysjNry/rRikwgCPKXn0LRDU/0RpYN
 hXrmqPu2O9lpzE/XIm2jBk29oz1kAiaVyv+O3l4pKxqeNMUEermQK4ek+lMsD1NEwd57Cyfnuz4
 FNCjA23RIVZONoSrG9DQQkESwSoqZf0b9LIoMHW3uEcgdPymwgnUqcGm2SB2mBAYHlitRaVkKlB
 1Ld9oEQAzXCCVJLkjdcYDjEJ2BWV/uf1ADNRM7YW2ReHIXMNhhB7/d1j7mYC6uFnB/3rhIqzMt/
 CiBxR7Stks+eCMEHR8DEeed2U4LUNlS2eQuekj09pBHe42mrAD552tcleEHq81awWBww/u88Wjy
 HZ0uGMjhFZGzL6VHcSR2EPaQWjf3XvfA=
X-Received: by 2002:a05:6300:218b:b0:3f8:beca:1034 with SMTP id
 adf61e73a8af0-413fb3cfd8dmr247038637.46.1796256454218; 
 Wed, 02 Dec 2026 16:07:34 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cff4c1asm22727840a12.15.2026.12.02.16.07.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:07:33 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:07:26 +0000
Subject: [PATCH 15/17] hw/net/vmxnet3: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-1-v1-15-ede819bdf74a@gmail.com>
References: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
In-Reply-To: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
vmxnet3_qdev_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/vmxnet3.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/net/vmxnet3.c b/hw/net/vmxnet3.c
index 24c551a054..d82403caa4 100644
--- a/hw/net/vmxnet3.c
+++ b/hw/net/vmxnet3.c
@@ -2266,9 +2266,9 @@ static void vmxnet3_pci_uninit(PCIDevice *pci_dev)
     vmxnet3_cleanup_msi(s);
 }
 
-static void vmxnet3_qdev_reset(DeviceState *dev)
+static void vmxnet3_qdev_reset_hold(Object *obj, ResetType type)
 {
-    PCIDevice *d = PCI_DEVICE(dev);
+    PCIDevice *d = PCI_DEVICE(obj);
     VMXNET3State *s = VMXNET3(d);
 
     VMW_CBPRN("Starting QDEV reset...");
@@ -2481,6 +2481,7 @@ static const Property vmxnet3_properties[] = {
 static void vmxnet3_class_init(ObjectClass *class, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(class);
+    ResettableClass *rc = RESETTABLE_CLASS(class);
     PCIDeviceClass *c = PCI_DEVICE_CLASS(class);
 
     c->realize = vmxnet3_pci_realize;
@@ -2493,7 +2494,7 @@ static void vmxnet3_class_init(ObjectClass *class, const void *data)
     c->subsystem_vendor_id = PCI_VENDOR_ID_VMWARE;
     c->subsystem_id = PCI_DEVICE_ID_VMWARE_VMXNET3;
     dc->desc = "VMWare Paravirtualized Ethernet v3";
-    device_class_set_legacy_reset(dc, vmxnet3_qdev_reset);
+    rc->phases.hold = vmxnet3_qdev_reset_hold;
     dc->vmsd = &vmstate_vmxnet3;
     device_class_set_props(dc, vmxnet3_properties);
     set_bit(DEVICE_CATEGORY_NETWORK, dc->categories);

-- 
2.53.0


