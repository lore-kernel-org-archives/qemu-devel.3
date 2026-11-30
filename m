Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA08606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2pmOAge
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY7ak-0002ih-Au; Mon, 30 Nov 2026 15:03:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7ag-0002gt-Ue
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:03:10 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7af-0004wk-Cr
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:03:10 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f052ae3c86so59383535ad.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 12:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068988; x=1796673788; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lql5wwmYSWj4pYmfB/UzR0nIHq8d6otDXeEAQ/I4lZA=;
 b=Q2pmOAgerTR8/Vf7ImOnzMzQZm3A95pYsL0T5yCg8YWXTy4sKlvuqk5R33AN9vn3Vm
 1LCCsgOg7h6FFrhhvgZt3tlvhFEJlnEB8+e20C8DstZKXdLF+7WMCD6iBB6I2kg6AQFP
 DTJTjjzROqtAPsaMH5vM+lMF5FXIobck4OhwbFMbriWQYnCdlSZppP49abisL2ei7rTp
 Q2SZhs2+LLxfLXBDFuDOCiSbfLxuy5lC3l81DplmcdooqHotaj6P2cV25rcLaR+ceiE/
 VJBtRWOsttoMu6cueDgGvsCEJ9hWUDb1aIXbCc4DzZkWRpe6FcOIKfuzDUjtMTi5Il69
 IiCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068988; x=1796673788;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lql5wwmYSWj4pYmfB/UzR0nIHq8d6otDXeEAQ/I4lZA=;
 b=kX/4wzLZoZeP95EioZGg+5UdDaobehILuy0UmkfgVFY1JT/vkmP0t7gStJkkXiB1nz
 dVusUBYChwkPdcJoGcyqNihtTr9WTbnSeYyQuTTGPzInNpC2apJ1eX/53bQkwz0Uv2sH
 cI/2ItDKpzmnNLpeeaqG2esEEATZTT0vXNPAoADgIc7R/+abtApPS9jLQwaz+xDWgAU7
 IlWPgH6YxzUKQAHDdTE6Jv4BDRF3bB3SoLsvNat6joY0Bu0Ss50qpdIQZjh/CwFXMbWB
 YCy4KJCz2knNxPW+aqflaY0YLjL7j2WXx0W3LJkjQpWMgtMTKtqfNAQojwAsXAheaU+c
 1InQ==
X-Gm-Message-State: APuU4Z9T/yHQ2jfrQSfsfTQjGy2StcpC64Z3klxpjIwLnmZhng4PN2YC
 UTpa/4Vwwp7dHK/32mJGQhWAkRTm1vTx6aGUjIO/8Z2KykVzabWJ+rhj3HPwyX1s
X-Gm-Gg: AZFdTZfhUc7A7jUdkZqlr35Ur8bJ4v0mtjZiszHUFsOmIdbDO4csRsKKQhFwbiCds+c
 oxFo1vwdAaHS59kgSlP9dSZRm6cESK6nw5XBnyWS09yx8EAjW9WR1QnK4k7aY+PMVirWubnr8Pu
 tLECVrsm19I9at5T+ikusaS67o6VkkXFjqSxqm66F89ABgTEllMpsnKlJCvezI20E2DGjeVYwgJ
 oJDAAdT0Np2D+zfv4leKp4Oci0aYNf8T5GV9DaQ2BsLIRgVNiD26hMnIRNxaKKpmHFhPQmsoorA
 983LQL2yxhSLz/YNaJeSPHs2ep5Mmgh97SrSCHO78IAlw62ITklQPqRV2zgkv8deaTZJ/hlcsgV
 GkgUwbWKF90trhWiE5mYuWCQFAy+6hJrySDXrpOgbRgBpCUT1UpVjR847l1JQ5IOXOlPOflHxOv
 mAk9F9Ow9Nz7fDk+Qomv0DyrOuTbAwV16tsGZ7fxemuSAXOvrAg1b0PT92IBNPsauc3ak+c7n4P
 6LKXgSUM7OIS8gNGu/Nn0DdeIKaB4T2FmY8e2eiExRt/BmDa6nGGkC+M+ffHSpo2c5eQvv5wajT
 0oGHHRLej6gCq6WArXH+70wLeNXtam/NdVbbZ9Bj9wCNl0YfwHEQCFMvKlhGP5uCEYhkAWneLlD
 rwIaIoLXZxVAfZoNg
X-Received: by 2002:a17:902:db08:b0:2e9:5ed2:c394 with SMTP id
 d9443c01a7336-2f03f1ba92amr381427025ad.44.1796068987959; 
 Mon, 30 Nov 2026 12:03:07 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f14fc8csm167112605ad.74.2026.11.30.12.03.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:03:07 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 20:02:53 +0000
Subject: [PATCH 11/11] hw/usb/pc87560-ohci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-b4-usb-resettable-v1-11-2ee503f50c8a@gmail.com>
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x634.google.com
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

Replace the transitional device_class_set_legacy_reset() wrapper with
the ResettableClass interface by implementing the hold phase in
usb_ohci_reset_pci_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/usb/pc87560-ohci.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/usb/pc87560-ohci.c b/hw/usb/pc87560-ohci.c
index cc00f6e..5c18206 100644
--- a/hw/usb/pc87560-ohci.c
+++ b/hw/usb/pc87560-ohci.c
@@ -280,10 +280,9 @@ static void usb_ohci_exit(PCIDevice *dev)
     timer_free(s->eof_timer);
 }
 
-static void usb_ohci_reset_pci(DeviceState *d)
+static void usb_ohci_reset_pci_hold(Object *obj, ResetType type)
 {
-    PCIDevice *dev = PCI_DEVICE(d);
-    OHCIPCIState *ohci = NSC_PCI_OHCI(dev);
+    OHCIPCIState *ohci = NSC_PCI_OHCI(obj);
     OHCIState *s = &ohci->state;
 
     ohci_hard_reset(s);
@@ -315,6 +314,7 @@ static void ohci_pci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize       = usb_ohci_realize_pci;
     k->exit          = usb_ohci_exit;
@@ -333,7 +333,7 @@ static void ohci_pci_class_init(ObjectClass *klass, const void *data)
     dc->hotpluggable = false;
     dc->user_creatable = false;
     dc->vmsd         = &vmstate_ohci;
-    device_class_set_legacy_reset(dc, usb_ohci_reset_pci);
+    rc->phases.hold = usb_ohci_reset_pci_hold;
 }
 
 static const TypeInfo ohci_pci_info = {

-- 
2.53.0


