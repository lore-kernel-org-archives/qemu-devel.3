Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BCE606A335
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRfZOpzj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPOY-0000ig-76; Tue, 01 Dec 2026 10:03:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPON-0000ep-7T
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:03:39 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPOL-0008LL-Er
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:03:38 -0500
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f045b921caso68239065ad.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796137416; x=1796742216; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Tga8fcfkiDl2GEJPhLETKJAUv+BqcbMTa3/oo7Jm6cM=;
 b=nRfZOpzjvvE9eon2dG1pWZfbvKiCSXuPCK8xnkMVXbejBi3vbzWXzuArwpApZyyskU
 9QE3VqrhQhoYeI5CAPLebVUqicU1JRW060YzO8qUQ4PCwYq0NbsD4xBRU6+hrXn52LUs
 ZP6zPRT/eSuhf7WJ1XZKR+R8w6Xv1RL5E0fTQcJ2ZyfGy7wWqkV31Vo0RkCOAhvu2sDu
 kzEnl/GeldA8Jlr0Nb8MWrVgTNGkl/z257OEi59DRZr8Ljo+hXzugGJu5uTp7DTpwYAK
 4IjwcOGF1TCjvs3Fs/B74Tqf14A7VyAgYdrogC/9D4pXixo2gXk+8/J2/JEVlX0t2Of/
 x6Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796137416; x=1796742216;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Tga8fcfkiDl2GEJPhLETKJAUv+BqcbMTa3/oo7Jm6cM=;
 b=aI+zY4rPdaNrboWzZCOlv5WLxt4EgLM3SJS1R7UV9ne3O0OG3czg6DM015/2WwzgwF
 f2Un/13rSZ2StGSlrIXBrNXlNr656RkTm4X9mY7hkCgrYIea2p6mOMN7VFfa9MnhCaqP
 9nGvfFUYRPAdXis8xV9On02IOJjN+UOIASUT2/Voib3z6PamVTSTYyMOgAXvGjpC334o
 GLjosrXZUT/sGPrZudpbNij2gbuFo1S063L4mIkkSDUefUXQZSgZesjvuK+wUwroR+af
 9gtuCLT4RgcpMatzOOuL5KeBNB31GeqW8XW0K+CDkL/IbhoYqfYNdbJuOKQEmj35Ac4k
 u++g==
X-Gm-Message-State: APuU4Z878KL8WUZAaQquK5kZBp/PgBW8xOPmVWeIZxAP2XpVvnPEnx6t
 Hylk7+ihysE/brW/n9ZjuV8C1DPCyRJvqGxgGIIZnk7Yd3vo7oTX4vdw
X-Gm-Gg: AZFdTZdZ8xqQGaEm4v35Q1ShhwH6k1WVvzdNFF749ymHDJzZWfpRHoPcEbP12BKoeOC
 AfpnoTvGvyiHYy/Lqo0JeO1c1KuvoP800s3S0O6OnT2r7uAy2EeAYyJPLoMSZlM8r6zt0lA3tq6
 PV3Q6YIiLDHPrLBiZ0RB8ai0/K9D/3d3tQ+hOjAVNWrCvpVYiTCajfP9Wb9v6Ti6eloM905dY3y
 oRx2BS1SRk3k0tVcjQUuTrKqNeT5QWDgqoOG/abGRnoPG+P3D6V/hMw6GvxqQQnakP6c6UHsJVl
 n7Kushj1Ppp4K34QyqQjS2kvxZtYQyINTdL1+BdcmnJX/aPJteAlkbv97O5t88fDevkFDPkRw4V
 GOBTcK+ngTJA/A0Ptl8mCDArDshOCh1kp3vhuy/q4xrwYK8RTOlcZ1h0PUt7JrS5IW7vJtcgMgE
 /NQjtm89rlF45FAqi7ITPq1x4mGbxWRiqkcaAWHbPLTp8JtkfbBF+nO6S0Tz0bJ0zwhDpzSJKd/
 fAL7AKrTsywKcuqWzpfFD/uDXRW650WSDNwJcCIlAyd+NWWb5zI7CPF8g9b6vtJnXparuztVVIW
 j4mHD391j73IxauUTLKlOTCwYnM5zoaqGaZoCM7xvJcOVdbeNmuOWZ++bdXdsmiYaghST6opH92
 4lJcdsrCDnkMJli6e
X-Received: by 2002:a17:90b:4b0e:b0:3b1:8380:a9a0 with SMTP id
 98e67ed59e1d1-3b41c95c18dmr39679941a91.46.1796137415723; 
 Tue, 01 Dec 2026 07:03:35 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b6fc28asm29133768a91.1.2026.12.01.07.03.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:03:35 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 15:03:33 +0000
Subject: [PATCH 3/4] hw/nvram/mac_nvram: Drop empty legacy reset handler
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-nvram-resettable-v1-3-eba0a38e92cf@gmail.com>
References: <20261201-nvram-resettable-v1-0-eba0a38e92cf@gmail.com>
In-Reply-To: <20261201-nvram-resettable-v1-0-eba0a38e92cf@gmail.com>
To: qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-ppc@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Peter Maydell <peter.maydell@linaro.org>, 
 qemu-arm@nongnu.org, 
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

macio_nvram_reset() is an empty no-op and TYPE_MACIO_NVRAM inherits directly from TYPE_SYS_BUS_DEVICE which does not implement a reset method. Remove the empty callback and its device_class_set_legacy_reset() registration instead of converting a no-op to Resettable.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/nvram/mac_nvram.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/hw/nvram/mac_nvram.c b/hw/nvram/mac_nvram.c
index efadb3c..b2e350e 100644
--- a/hw/nvram/mac_nvram.c
+++ b/hw/nvram/mac_nvram.c
@@ -90,10 +90,6 @@ static const VMStateDescription vmstate_macio_nvram = {
 };
 
 
-static void macio_nvram_reset(DeviceState *dev)
-{
-}
-
 static void macio_nvram_realizefn(DeviceState *dev, Error **errp)
 {
     SysBusDevice *d = SYS_BUS_DEVICE(dev);
@@ -146,7 +142,6 @@ static void macio_nvram_class_init(ObjectClass *oc, const void *data)
 
     dc->realize = macio_nvram_realizefn;
     dc->unrealize = macio_nvram_unrealizefn;
-    device_class_set_legacy_reset(dc, macio_nvram_reset);
     dc->vmsd = &vmstate_macio_nvram;
     device_class_set_props(dc, macio_nvram_properties);
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);

-- 
2.53.0


