Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB11606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 03:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BqE39F65
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe24m-0007IC-HG; Wed, 16 Dec 2026 22:22:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xe24k-0007I2-LZ
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 22:22:38 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xe24h-0003f5-BL
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 22:22:38 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f4f5bf835dso2420595ad.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 19:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797477754; x=1798082554; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yAsjmSsoQSCmsew0w+kn8c+iL+D0t7/cOb2+g69qNZw=;
 b=BqE39F65pu2B2cpvdgLQXy8te15AyGiTAkWRh8BfitSDYcmPXTyLuzSQtqd3yMy81Z
 ZqWhiimffQz0ptOW1FCz3hUhhVHytyeJMotMpo0wfkstl5dYJbKiIOIKwhx5g06/eDnK
 d7HBxBmW84W1cqua/YErI6yYavYatqemFMXV25CtQMmY8Ux99q+wne3ZztuC16+9f6Og
 6hJ4Kbw/hGXR5RkhB9b0gUut7kVeu7FiOYwrxyRrHOG+0hKrjs5F9+Xqd48LhDsEYxV/
 ybPH1i8DtFXWrDrDDiNYmEI57YrGZxIDpzLdbnXPWNCQpplHWG4wMHNddmBsYD52BbEy
 6TRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797477754; x=1798082554;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=yAsjmSsoQSCmsew0w+kn8c+iL+D0t7/cOb2+g69qNZw=;
 b=bLI3iXdvIJDITNytJRVXvWKVD6DzVAuYpyQDIiTHHvBfXTlE6cv8FYtdv8nvcCtQrl
 /w4siq7aCQqm26AxbtM/7RnuktC3KqSkjyxQtT+4kHYX0x47wfuzBDtWYhyFgxoZ3wfO
 oLbCnWc8qoIxFjGvxiHx02UOrzpYKfTu+RdI1ZW935D3iS1BeaLLzH0MMI/7YdSJ4asg
 JFAQrPRozeRDSY4WK/HzHmrhmlqDQ2Z+vNZlyCTG799Jf9vjQfXNVMvOdJUuckJgVlQZ
 vZwHxiPPt+A0xSI6owZco4NHMr/xHLwZud1UHIgivE4Yuf0BKjlVkQ1gxxjJ2/qjymEN
 JsZQ==
X-Gm-Message-State: AB4q+uE8s/inFo0cfiOK5WtXMFgM6nTrOdp8N/kolebQlHrmVKCYIOO0
 2k/+NoVpbu4hvkyDLZig7NRDRozH4BHVVjgaY8JaGiY+CFaA95WddJlbcimJX+PL
X-Gm-Gg: AZFdTZe3G/e4HcLUSC8o5EPkIF1RvaCX11fU+zUyjgwoy5WMhEWUzOtysRPynCFVBpD
 Zo7aZej94k2tVPAeBDoSgPxu06S3FMlu66uUAN/K3Op31LckIx/9QWMe0Ubwa+FFQ6T8PkuvwRU
 z2yk5jEHqpe1pW16ngkcVvhVGd5C/YL8tr1DmIhXvv2BUbRd/ne5/VKhdceva9D5NOYq3sUVAdD
 g4EaC2/H/y0QZE/svzaQ2Qe4kjMiVrQkia3p1Kt5ZwCyFCySYsVUzpZbuThyaADyoIs1q6cwcII
 KQG74bfzsf6XRnMy2fJsv5fTUHBwccRrAztdnQKfYo9WZm8HO22qCe1Wisn0nMEPWXhLN4ESUHv
 OJrMLWcQlHAoy0863BmAzmaaN3wcExa54aZIETXXmxan/QYhBsFPoXUJcTi7gmIdER2jbpP4CCR
 6OnzCRG8W2q7kZT3FZDL0+TNURW6dYV+FWeGor/HTpuusVJ/6wCFdxFt7UKB21bDMNVRk7YIto/
 3onz6tSDDyZLgKu4cHPl6DlwKb5fsFL/0p6Y0ItkAWNbKfhhLrUWZVweo1z/GpHUQTLaZQN3obJ
 vv0mfFUJ2YE6Rl5AmGrVI48Ajl67Rj6hELvPDU4blFtomHxGdvmL5sPqeQuLw+Ae5UAC
X-Received: by 2002:a17:903:36d0:b0:2ef:e864:e0fe with SMTP id
 d9443c01a7336-2f548a01f75mr4352215ad.25.1797477753894; 
 Wed, 16 Dec 2026 19:22:33 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509b9f049sm64426375ad.47.2026.12.16.19.22.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 19:22:33 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org, mst@redhat.com, tangtao1634@phytium.com.cn,
 alistair.francis@wdc.com
Subject: [PATCH 3/3] hw/pci/pcie_doe: Remove unused pcie_doe_fini() function
Date: Thu, 17 Dec 2026 13:20:14 +1000
Message-ID: <20261217032014.1498380-4-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217032014.1498380-1-alistair.francis@wdc.com>
References: <20261217032014.1498380-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=alistair23@gmail.com; helo=mail-pl1-x62b.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alistair Francis <alistair.francis@wdc.com>

It's unclear what this function is for and it's unused, so let's remove
it. If we need to free the mailboxes we can do that in the future.

Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 include/hw/pci/pcie_doe.h | 1 -
 hw/pci/pcie_doe.c         | 7 -------
 2 files changed, 8 deletions(-)

diff --git a/include/hw/pci/pcie_doe.h b/include/hw/pci/pcie_doe.h
index edbed76b86e8..11475192495d 100644
--- a/include/hw/pci/pcie_doe.h
+++ b/include/hw/pci/pcie_doe.h
@@ -115,7 +115,6 @@ struct DOECap {
 
 void pcie_doe_init(PCIDevice *pdev, DOECap *doe_cap, uint16_t offset,
                    DOEProtocol *protocols, bool intr, uint16_t vec);
-void pcie_doe_fini(DOECap *doe_cap);
 bool pcie_doe_read_config(DOECap *doe_cap, uint32_t addr, int size,
                           uint32_t *buf);
 void pcie_doe_write_config(DOECap *doe_cap, uint32_t addr,
diff --git a/hw/pci/pcie_doe.c b/hw/pci/pcie_doe.c
index a2a2cb099dad..84d84fa532c1 100644
--- a/hw/pci/pcie_doe.c
+++ b/hw/pci/pcie_doe.c
@@ -122,13 +122,6 @@ void pcie_doe_init(PCIDevice *dev, DOECap *doe_cap, uint16_t offset,
     doe_cap->protocol_num++;
 }
 
-void pcie_doe_fini(DOECap *doe_cap)
-{
-    g_free(doe_cap->read_mbox);
-    g_free(doe_cap->write_mbox);
-    g_free(doe_cap);
-}
-
 uint32_t pcie_doe_build_protocol(DOEProtocol *p)
 {
     return DATA_OBJ_BUILD_HEADER1(p->vendor_id, p->data_obj_type);
-- 
2.56.1


