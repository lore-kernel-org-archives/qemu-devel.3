Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68D87606A69B
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:11:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wyuaaPSv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYOZq-0005y5-B0; Tue, 01 Dec 2026 09:11:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYOZT-0005ss-Cy
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:11:04 -0500
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYOZQ-0000AD-UQ
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:11:02 -0500
Received: by mail-pg1-x52c.google.com with SMTP id
 41be03b00d2f7-cdb9f760337so6324047a12.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 06:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796134260; x=1796739060; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XNYvZhicEyUFQFh67bo+lJP2XFNOFeXJUvwcsmy/Lrk=;
 b=wyuaaPSvv/u/SzLclyJ+StDbJ4sE73DybVPr17u5l5iNjBDN54kSBdGU9/9KtKGhg/
 DJacrvrWFC7iU4adXv/pe/Zb4cAsujwyj4gx0v5VHqVAHMaytRPxAlx0S3HREMm9mdiW
 Aumu5nZDziPAn31Ougi3Zmlw0xF+l3VB9iOI0k00jb5qLfdK44rBk7FS3pboZYDqxEje
 gYDrcUz6nGqQ5srUVPoZDDEZgSO6d5Yq7XRwnENjFSKZfeX/lOaB6j+AYX0iJYpewJjc
 3AsxZGlP4HZeFwsuy8gWmucEK5FAIagOjH2s3OGJXSD7AOTYs4DSTQ+i/pNaCT44VOxH
 1eAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796134260; x=1796739060;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XNYvZhicEyUFQFh67bo+lJP2XFNOFeXJUvwcsmy/Lrk=;
 b=xlRbwigfE514g22VEy33s0FkSoq83Wz0LA/YQ23iKEZbHjqEVjE+xzCC8NAH9RdXUm
 6SoJxK/wUByyL/c20vuh8unicpRBCshhiTGYeZDOIQ88iQpdgDS8HLYP3f0L8Ld5O4gx
 r9+ukPwNstK2mTiU7O0QXc20oGw3HJVUeQ/eARYqYv4IGnaGAyyU29o+6e12JDwldEgX
 Rttnl4YsVL1uGgGl+YupCB4B7DRTGrw2W925X8opK8LeovKLOpDii3WI09bbrc9uKRlf
 Wz2imJE1jhlMTH2L0nf81Wnm+KNVTTn3m1Jf1eiePusWDzZLdWzmblEIVivx19AAZ6tp
 Iftg==
X-Gm-Message-State: APuU4Z9Mw3ShhXqrqEq4q0++Fmnzpcy3ajleXkIhHSGywUhl+Qg17HmI
 ucpHCNIgVTIt6ua8j+CezYV3JkfLklZMJdLliuI46IJ1Rsc6FKpTmNgr
X-Gm-Gg: AZFdTZecTgrKxzlsfFlqTp84di19imULNocsvvisYdeRuLyIlb7YkA+/LSMpE/MLhTU
 emxx9d9OK1TWXfDI6bdPAtJQPr46vKmKZmP7IPAX953YI63c9wm6hIAEafC1uLgJ3pUcliJaD18
 enYOliqPP4pIwvCoOGgiLr8zTKF+WrtpQ96EBE7Oqfs3YaCxrs2+hJ1e1mpWdFD1YMNpgVtjMMr
 cXp2ZXBbqMQOo2r91tf7GJXmFbPcEb7vrGRu/d5fyNu3BhcDEjBLGzgHOHFHCMfo4GvbjNh5fZC
 H6dkOW3K9OnViGtbBmYFZb1H0zPiQI6YjF80zWYP9J2FMJxpIqt1IlxFGyh3Q94ZUMY1gUO2Mq0
 jRuVj/tn4/K3V/3bP5JjwzAglOd7nqeuNUlKPGuN7oZHVKszhL9Zpmzh4snYgsfkx6mxCytOabu
 AawLkpeE5/hVXB2Xw69AT3H8r4Hesn4Rz9ngjq1qrQRl03Okd4RCPULbabmLlIC4cKrv/eq/J13
 tAGtcXZE8YdhNEyhmb0XhliirdKGYSKlnr2UoWHNR0Kp+UwLg3BE6sxamjb+EhEBNmZ6zYEGYtt
 HWDCgiJhfx7bb51OFwp+y4aC/TpOxwM5RMS+kZLmDpXPV1uaM2cSgs/9UVdRV4kAyXP/X6U7R9k
 iOjLqk8LGt/fAtDU218OxC/kZFqP022A=
X-Received: by 2002:a17:90b:5289:b0:3b0:9bfa:72ac with SMTP id
 98e67ed59e1d1-3b41c908147mr25449938a91.21.1796134259469; 
 Tue, 01 Dec 2026 06:10:59 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41ad0a34asm57821578a91.3.2026.12.01.06.10.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:10:58 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 14:10:56 +0000
Subject: [PATCH v2 2/4] hw/isa/pc87312: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-isa-resettable-v2-2-9e16fad75111@gmail.com>
References: <20261201-isa-resettable-v2-0-9e16fad75111@gmail.com>
In-Reply-To: <20261201-isa-resettable-v2-0-9e16fad75111@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 qemu-ppc@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, BALATON Zoltan <balaton@eik.bme.hu>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Bernhard Beschow <shentey@gmail.com>, 
 Bin Meng <bin.meng@processmission.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52c.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
pc87312_reset_hold().

Reviewed-by: Bin Meng <bin.meng@processmission.com>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/isa/pc87312.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/isa/pc87312.c b/hw/isa/pc87312.c
index 2a2c3e7..c4f8e33 100644
--- a/hw/isa/pc87312.c
+++ b/hw/isa/pc87312.c
@@ -282,9 +282,9 @@ static int pc87312_post_load(void *opaque, int version_id)
     return 0;
 }
 
-static void pc87312_reset(DeviceState *d)
+static void pc87312_reset_hold(Object *obj, ResetType type)
 {
-    PC87312State *s = PC87312(d);
+    PC87312State *s = PC87312(obj);
 
     pc87312_soft_reset(s);
 }
@@ -336,8 +336,9 @@ static void pc87312_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     ISASuperIOClass *sc = ISA_SUPERIO_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, pc87312_reset);
+    rc->phases.hold = pc87312_reset_hold;
     dc->vmsd = &vmstate_pc87312;
     device_class_set_parent_realize(dc, pc87312_realize,
                                     &sc->parent_realize);

-- 
2.53.0


