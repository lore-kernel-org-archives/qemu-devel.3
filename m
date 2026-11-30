Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F443606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xkt0Fp0p
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY5MS-00046H-Ss; Mon, 30 Nov 2026 12:40:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY5Lp-0003N4-FK
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:39:41 -0500
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY5Ll-0005lX-0j
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:39:40 -0500
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3b43d30822fso5643601a91.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796060373; x=1796665173; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fJuJiPuThAQQMguAgTxlnEXOvd4WUSmsId8dGlzyDH4=;
 b=Xkt0Fp0pnbCOW07sABX30vFRVKkhawpjp9IjI69W35YIYh0L/o0qBgeoaUL2pPKq6D
 bnSko6lGm/VmAdRCt/Wu58QXbpRZT/SUtOiJqceormIi8E2zMSHY7XrA12J7tSwY3TEt
 3v7SgC3vYypm6f4ypF3p7TXcH4MPFqOPh5mqSTfAcgFl6VYPsRlUX90nGOOaE8bfgwJ5
 SwmJll12SCVO5m2KeShYLo01xbSCidwGcgaDWNFmjHnpPdJ2IDDvfN3rjqWeY0Rr3Udb
 rv6DyToH7X6Nd+hRuFYJXoffb4QDjAJsaEjtg08rFj5EdQ4RQtaMcHP+tKsiPAYGZYMD
 N45g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796060373; x=1796665173;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fJuJiPuThAQQMguAgTxlnEXOvd4WUSmsId8dGlzyDH4=;
 b=op5dQGgqWX7iQKUFVeTOyuDYauzXvVPaoUebSCHGJPFesJUFwjkDn8b49FNXpLcR6M
 4HolhuQE1fF5NO6qe3WPHGKP1Iaa7sgZUuBL64KTF9nvrDUFFp2tWMnSzh9/lECVRWHh
 JXARsero5B6geRch8QoyOfvnrfvJUt+GuNWlNYCiBAmfFF9a6XHqYN/rxwArsrNgBgE6
 HqN3lFiKY2gqTdHPrGxRYKpLBKZUI4/TErl1ktRPZ6Yx87+nIO9/dHha5UD6xRWku8fw
 G6W+nxr90HHe/6XL7bDmIGwu4qCfquQ9LZFotj0bY92CyrzaVQRgv3CKR6ch9ajMqtJo
 aXIA==
X-Gm-Message-State: APuU4Z+iVEM3GL4bU+L/VYXavA9neAw+JU3Y3MFep0qzMIF+dKGitgcj
 BrBhJpE5rAsnbMxOSSg4tYWygxSCmrHE1CyCHVIwQD6aCKFZwqdShEM7bgEB/776
X-Gm-Gg: AZFdTZe/02XV2GJ7sefpLxKK5LOB3l5kYDUUiBFL8kNZbbPjmtIJgljixL+2l6KCRrD
 rdL87G8PXWcqA+T65UsAP+eagTk8RMRD30IUZI2aYocJgoGtN3L9IDjYQqfzWVAxgeu0jopgkZf
 Pn8Zy9Y54TIR2omhNSpmP4HCz7KQHL9AnQWEVHA95YoQOKCKDNvI8ghV4O0p1u04Ck/Hcrgq7K2
 gwT6A5qc9Sp4GfmFc+PwdQPQ2YRDgXXzJG+3cODfE+IXwWouJMzhlVsspztFZMXh0Z70RRLioZQ
 bk9D7xxH7S2gS/cqXj0NrP6gD/YS8IhlwGGnJbh2+C3UzuBlo2vtJq65Ty1nhO/zu7HaHjsuG9o
 ljOuo/HdGSZI1F9U2bv2Md4yRK2ZGmZxn95lP2AKXcrn9nnnC/1KruQ3Ez3kq6+eq9EJpxH2ir9
 CnwrIOoOMpQw7vvZOQQPJYtJAG7S9jW67MJ8XyH3Zvx/Rpwbu/TzJFRaJTWUM1cy616QhNT/lpx
 +Ekuo7Ui1JzHv0Fn3fBsE975T40QgP8c35/p43W1mKSMnVlakYajsovCMAxrLuX2Z1wOD3uAmJ7
 leI2Tu4SFhlsJgpouRWPo7rbByZi1u77vMfLfQcGLWDwfenXYq8RaYjPY5TuEpbR2hGjFKoxYGV
 buOeJLLQUmv5XVEuSG1QCqAA4MLm8rHjr
X-Received: by 2002:a17:90b:3a4d:b0:3b4:52b:4dd with SMTP id
 98e67ed59e1d1-3b41c9c0507mr35000816a91.65.1796060372640; 
 Mon, 30 Nov 2026 09:39:32 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405ffa98esm56117068a91.17.2026.11.30.09.39.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:39:31 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 17:38:48 +0000
Subject: [PATCH 1/9] hw/ide/ahci-sysbus: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-ide-resettable-v1-1-b4601db78a8d@gmail.com>
References: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
In-Reply-To: <20261130-ide-resettable-v1-0-b4601db78a8d@gmail.com>
To: qemu-devel@nongnu.org
Cc: John Snow <jsnow@redhat.com>, "Denis V. Lunev" <den@openvz.org>, 
 qemu-block@nongnu.org, BALATON Zoltan <balaton@eik.bme.hu>, 
 qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1032;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1032.google.com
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
sysbus_ahci_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ide/ahci-sysbus.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/hw/ide/ahci-sysbus.c b/hw/ide/ahci-sysbus.c
index c722e91..8e82627 100644
--- a/hw/ide/ahci-sysbus.c
+++ b/hw/ide/ahci-sysbus.c
@@ -37,9 +37,9 @@ static const VMStateDescription vmstate_sysbus_ahci = {
     },
 };
 
-static void sysbus_ahci_reset(DeviceState *dev)
+static void sysbus_ahci_reset_hold(Object *obj, ResetType type)
 {
-    SysbusAHCIState *s = SYSBUS_AHCI(dev);
+    SysbusAHCIState *s = SYSBUS_AHCI(obj);
 
     ahci_reset(&s->ahci);
 }
@@ -73,7 +73,7 @@ static void sysbus_ahci_class_init(ObjectClass *klass, const void *data)
     dc->realize = sysbus_ahci_realize;
     dc->vmsd = &vmstate_sysbus_ahci;
     device_class_set_props(dc, sysbus_ahci_properties);
-    device_class_set_legacy_reset(dc, sysbus_ahci_reset);
+    RESETTABLE_CLASS(klass)->phases.hold = sysbus_ahci_reset_hold;
     set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);
 }
 

-- 
2.53.0


