Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB939606A33A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQhw82vs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXz72-0003az-Rz; Mon, 30 Nov 2026 06:00:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXz71-0003aQ-SG
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 05:59:59 -0500
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXz70-0006sB-6U
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 05:59:59 -0500
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-3b54096b2d0so1589474a91.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 02:59:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796036396; x=1796641196; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hjZvPxgQNBdZ9qJBPPcRCc/froLiZaeE3kodXV3Fb30=;
 b=sQhw82vs11izm3eyD28sryDLlu9IXTl6B9KH2pCCf4KiRmDzYvaKxSDwRPA0yq1iff
 QqMj2huAdh4gE7xrVQ0MmaUka9pXwm+Rw1jMSAiGvUqUZ1csC7D32JayHT2T06PKi0O4
 bYDUMNOCKnTv3DYPcTFRQpKs2c2g+W0QK6vehVLrFRtr5YPApoe6nOUaXa4hh+jYKzyd
 NUtUAkNUA40aSMhthp1cRmT1fqMzE5o/jMqHlp1xmZmukK6McagQpsOLpIEGgEEr/IXD
 PK4s4+b4Vq2n5qOaB1isMa/NUVwHZhTtv3xgmMjN1fv0yVGmv6Vku0gM8RTKCmB81q0p
 j+6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796036396; x=1796641196;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hjZvPxgQNBdZ9qJBPPcRCc/froLiZaeE3kodXV3Fb30=;
 b=hkMGhH63eBGNGEj9v0Q/yOGANSB6aNHMiU1rQzeLy9w2fQ9UxlR97UGzCDuJZed13m
 VQt1Eywq38wIRc6htvsYmL4njK0Q6sspeMPazel/2LDGifiGkqrujxfssldI73Xa20Kt
 TZGbRlUWFvXupD6Whp/ewziuCBLXF2GCVWxzAH++jJkQfu8+Z9uo45KtCNVXYixpxpoQ
 xRzJLhxhDsPiJBUfcn8SOJO/rbnqszT/+hzgAME7tEs0T2zmYu9aBx9bipDeqINg1pEx
 IxWP1NriNE1zEfzUu/anyciYA7odOyAvDXeyZ0G1/SgYMolg9aomz4LPHoz9wU6isafV
 7o9Q==
X-Gm-Message-State: APuU4Z/LcC1ZD47cB4rDmBJQXvkBbpytNt10RneAwug75RxERSNzbRki
 MYzt7mAPSuUGkUJaj+cl2YTEJ+IiSjupbKxu/qgi31dxm8XFutqagquJpu5LNpoL
X-Gm-Gg: AZFdTZfCr7UEfldg+8K0n3H+A5q60Yj9cvBHS2OytOM48e1ndnMvisRxJTOi4syPV6w
 TytCoqOzQb2kx9qaoky3r2pWNv5C21QY7hogJdzqSjqoOB80bTq/GYE+hvpVhazNOvRdV+oOt1v
 RAyxU5D9KmiqjC1NYmiAOAlKBpR+bSsbeWv4honXnVWhr5ysmvqvbh9/8K+SJO4CfOZg277uzhM
 gDZfjQ50Qj9YOG2XIfcVI7vIluiGjPCYMz8bW1fHK+hEysyAHicODWwUoSgrvPe+84CAdZoOiAA
 zScPDei1VFy1UsFbvUK74XLBOkVj4fJsaWMljo3v4h0YxYARnwUo+14cw+tcv3UkXHIU0woGWJP
 gBuRNUKuh2HypRAu8YucHUgRzauh4+Ce+v+jTn2a3y3yyULS2aO4MJd7hxl7+Lau7nUyMsG+tFA
 26AU23uN/O4FetpBKOMJiZLNY6Ut2hFEdhyEhASFimXkIOxfla32hKqmJu4iGXyknrbSXtiKuwV
 JYDnoQp08tVgqukIXgzazlMJgkdykhLURXsBt5/AA3l7AkkH7rdp2CNNX00XAYC5trYH2Em5OeJ
 RHRcZhL2WAZ+1wBnQmMlKa0OYZwXI8yLmQvUsIKuJ9zHuFAA7uXDMRebwG3OBIWFzDBkYTtIYRk
 Oj1KL/ZjrVkC4ZNhoIYG/371uqRfAllQ=
X-Received: by 2002:a17:90b:2f8c:b0:3b4:10c3:c1b6 with SMTP id
 98e67ed59e1d1-3b41c9286acmr33698302a91.25.1796036396556; 
 Mon, 30 Nov 2026 02:59:56 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41ad0b52dsm55899075a91.5.2026.11.30.02.59.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 02:59:56 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 10:59:54 +0000
Subject: [PATCH 2/3] hw/tpm/tpm_tis_isa: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-b4-tpm-resettable-v1-2-8222931a1f92@gmail.com>
References: <20261130-b4-tpm-resettable-v1-0-8222931a1f92@gmail.com>
In-Reply-To: <20261130-b4-tpm-resettable-v1-0-8222931a1f92@gmail.com>
To: qemu-devel@nongnu.org
Cc: Stefan Berger <stefanb@linux.vnet.ibm.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102c.google.com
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
tpm_tis_isa_reset_hold().

Also drop the void return statement on tpm_tis_reset().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/tpm/tpm_tis_isa.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/tpm/tpm_tis_isa.c b/hw/tpm/tpm_tis_isa.c
index da3a932..7780388 100644
--- a/hw/tpm/tpm_tis_isa.c
+++ b/hw/tpm/tpm_tis_isa.c
@@ -83,12 +83,12 @@ static enum TPMVersion tpm_tis_isa_get_tpm_version(TPMIf *ti)
     return tpm_tis_get_tpm_version(s);
 }
 
-static void tpm_tis_isa_reset(DeviceState *dev)
+static void tpm_tis_isa_reset_hold(Object *obj, ResetType type)
 {
-    TPMStateISA *isadev = TPM_TIS_ISA(dev);
+    TPMStateISA *isadev = TPM_TIS_ISA(obj);
     TPMState *s = &isadev->state;
 
-    return tpm_tis_reset(s, true);
+    tpm_tis_reset(s, true);
 }
 
 static const Property tpm_tis_isa_properties[] = {
@@ -168,13 +168,14 @@ static void tpm_tis_isa_class_init(ObjectClass *klass, const void *data)
     DeviceClass *dc = DEVICE_CLASS(klass);
     TPMIfClass *tc = TPM_IF_CLASS(klass);
     AcpiDevAmlIfClass *adevc = ACPI_DEV_AML_IF_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, tpm_tis_isa_properties);
     dc->vmsd  = &vmstate_tpm_tis_isa;
     tc->model = TPM_MODEL_TPM_TIS;
     tc->ppi_enabled = true;
     dc->realize = tpm_tis_isa_realizefn;
-    device_class_set_legacy_reset(dc, tpm_tis_isa_reset);
+    rc->phases.hold = tpm_tis_isa_reset_hold;
     tc->request_completed = tpm_tis_isa_request_completed;
     tc->get_version = tpm_tis_isa_get_tpm_version;
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);

-- 
2.53.0


