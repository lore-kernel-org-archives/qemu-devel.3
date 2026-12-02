Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 643B3606A33A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3HOUS13
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYqbF-0007vg-9U; Wed, 02 Dec 2026 15:06:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYqbC-0007tk-Nz
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:06:42 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYqbA-0000xs-Re
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:06:42 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f02ee04378so104799265ad.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796241999; x=1796846799; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xzCZsiz2Y64WIIWCPoJVofY/M+gAgFs1h9cZGYtb/QQ=;
 b=J3HOUS13Pg/sM1RuLYIaKg/KpGbpboVL9t/iktoY6EHQxDHu442UIwxs4p+2FiUqv+
 HdKoGGZFWQc1+59PFbOOyDc5xeI9qUXghDyPqO6Kfo3gl9oOJODeL9FSgWU08Stpw840
 WrCfH+WCP40jk4cecemFjwG7JrrSwNRxjq922fZ6gix0qGbWqoTquo0Tf2LioxOavywd
 3NJALD9mmpm0DeP1pJMeOT5ZCnfRMfV92iLYEHIYx1plRvx6+ePDdaI0XDCHA3CiHBtm
 J8pvEWPt29KnKPPd2vsQTd9PFvwrQzFRtqnvrDP5zi1YDsUCfWYmIinW4e1mU+KKvFVM
 7WDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796241999; x=1796846799;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xzCZsiz2Y64WIIWCPoJVofY/M+gAgFs1h9cZGYtb/QQ=;
 b=ZCYDrmRaDT4G1UkdU6pFDrOXKKxg7gecgi4yOKc57cep6fFkXUTfYfm+Q1JwFBcCgl
 y4HV9GfN6/7aNZunnQnh9KMu5v44asluaWSFQoPDOo3PhpjkHsgI5FqGwu61th87N43l
 3Fwdq1jkRbLKuwQJ9Q/iG9IBDWe7TL1u/jZLiOYIGQPmy00mSJuj3Uzz4AHblvabf6OG
 3/uhBjUTh0qMyBWTmbW3RaaEWDLxPcLISYDyvx1cy3KrFsvTB+jLZjAKIZx7nla9karA
 jSAHdciyP9JLkSwMqkkjE3uQomjLBK3VJ23aG1mAAV6rKjZSS/+24D4QkG+1bKlaKV/6
 ZWtA==
X-Gm-Message-State: APuU4Z/VUf9ra9KqnMgiaQiDafEMnCDeoF+4Rsc6sMPq75THE6TYbKiW
 t8eZYlta2BCu9pcLJ4fvoAvnth273m4n1YCAFbgmm7OMsb+cdYiLaONP2FJ2BGxs
X-Gm-Gg: AZFdTZepWoJ9Z5o73mH0x+Qa7ZMUJ4iluWevFy1dFLXvcyjEOrzmkwI/7g4P/NBpEej
 Aoxunyy0oJyYfk/IXwVrV+qF/SAceBA7xxhAbUnl3BPERRFTKKrjyOym/SO7raXwTlH5Pq6i137
 wWgBhL4nFQA5DLa9xmDLeTgE9jeTnOY9wk45vCMv1vUHTXGEj6frD1tLhot//PWeT0pcVjaQ2qZ
 xEZlCI7NYnjUTxAABQm6Wiw1EwYZimcYhXqVfYdv4y4JGjKisGqXl/b53MXhkdcWEuA7uDmMmyU
 gW8NFpoUSt7kk4XuUCFVWUEnyeW1FrBWILU25mKWbCBoupT54F0QKjLAfbmPLqqrtwm0YdXnkAN
 l3rDbmMhN34KvQDuqqK8CRePHtQpf219mOXDlpaRDUcVhKuHwqSpirANVBQZEK1WqkUt4W1ZAtZ
 YSKtCAqe9l7we0+OkJwwqIJ0hwaQ5QX9zo3fKMjmE3K9Of1QGLQ4ow9nq/P96cYsOwubPgcg1MD
 ikuiPUfVEET/LxcZsG0dKhwTjLTrlPNuKUzoMbeZbTbeSjA3CPxkAT7TexF7sjFzcz40lje7ZOn
 SvefC4QTR7cDE//M6is8oTpkqQYIaTOgV6T2Cxdpx5kBjoBZt35XrCHUE2gk4yAtu7TOZdOKCS4
 G2Kh4/8XLZODm+Y7I8bqaElaauCP6EeQ=
X-Received: by 2002:a17:902:e847:b0:2ef:e32d:f476 with SMTP id
 d9443c01a7336-2f03f1cf4cdmr458358245ad.10.1796241999462; 
 Wed, 02 Dec 2026 12:06:39 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f15f6c27cfsm38365485ad.35.2026.12.02.12.06.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:06:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:06:36 +0000
Subject: [PATCH 2/5] hw/net/can/can_mioe3680_pci: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-can-resettable-v1-2-dbfd4515c57f@gmail.com>
References: <20261202-can-resettable-v1-0-dbfd4515c57f@gmail.com>
In-Reply-To: <20261202-can-resettable-v1-0-dbfd4515c57f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Pavel Pisa <pisa@cmp.felk.cvut.cz>, 
 Francisco Iglesias <francisco.iglesias@amd.com>, 
 Vikram Garhwal <vgarhw@gmail.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x632.google.com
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
mioe3680_pci_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/can/can_mioe3680_pci.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/net/can/can_mioe3680_pci.c b/hw/net/can/can_mioe3680_pci.c
index fe1a91e..07db825 100644
--- a/hw/net/can/can_mioe3680_pci.c
+++ b/hw/net/can/can_mioe3680_pci.c
@@ -70,9 +70,9 @@ struct Mioe3680PCIState {
     CanBusState     *canbus[MIOe3680_PCI_SJA_COUNT];
 };
 
-static void mioe3680_pci_reset(DeviceState *dev)
+static void mioe3680_pci_reset_hold(Object *obj, ResetType type)
 {
-    Mioe3680PCIState *d = MIOe3680_PCI_DEV(dev);
+    Mioe3680PCIState *d = MIOe3680_PCI_DEV(obj);
     int i;
 
     for (i = 0 ; i < MIOe3680_PCI_SJA_COUNT; i++) {
@@ -226,6 +226,7 @@ static void mioe3680_pci_instance_init(Object *obj)
 static void mioe3680_pci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
     k->realize = mioe3680_pci_realize;
@@ -239,7 +240,7 @@ static void mioe3680_pci_class_init(ObjectClass *klass, const void *data)
     dc->desc = "Mioe3680 PCICANx";
     dc->vmsd = &vmstate_mioe3680_pci;
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);
-    device_class_set_legacy_reset(dc, mioe3680_pci_reset);
+    rc->phases.hold = mioe3680_pci_reset_hold;
 }
 
 static const TypeInfo mioe3680_pci_info = {

-- 
2.53.0


