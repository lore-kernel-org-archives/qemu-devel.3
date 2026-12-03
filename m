Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E43606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GFL783qP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYuMU-0003ng-3T; Wed, 02 Dec 2026 19:07:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuMB-0003jE-4R
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:27 -0500
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuM9-0005Wp-Jx
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:26 -0500
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8d2d4cdb478so3268729b3a.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796256443; x=1796861243; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mc9YkrHlj2EpFMkEor7wH2hd/5Ergj+L44DEjqCii48=;
 b=GFL783qPBbCySH1p2ZbbxLiswaClyi9P7EVTByAVZb1ctoOcpaCot9vzprfXZgEG56
 JhK1g7343DXG4ORdVGlPJcvfYEu1WaZlosmgwej9DOHGgWYKkv0VRzkK2NI6pKyOM7Xo
 oZWq+lJmvhfFmMQpK55j07RChE0OHkdKkHi5/m6k1HNwhoDOo4FypHe46UocQS01LG94
 srcjg4b/+pUZMA+OuEQNI6oB766IbTfu8lYtYyjHIig5qDLret0YhmONlZbB5B0c1sPy
 1KjHk7NDkq/3xAjK/oVtr9fAJp/FaQ9O8+oXP6MaLANn+U+nkS1ShUr+O6Hu6waO4F2s
 995g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796256443; x=1796861243;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mc9YkrHlj2EpFMkEor7wH2hd/5Ergj+L44DEjqCii48=;
 b=pSz91uc/4xixLcjz8/pi7+8uxJMZ78g4r7efqPr5b2sakRUnDQu5oaTLcbXer7k6H6
 vwU84HovY3LZHUfYAZTGuxzJjPBws9jOtH5uK6PywBy/egWr/tygiQdMH8/AmRq019dT
 TlVON1pHN3lt0Lj9WqN620oSc7vU0uGkp/LbvXq9wkIXv+AGZrLR/tq3wOwkICIRK7sO
 9/G8ARtF19GXlM34Et0gMftmTQb9C/XJERCPkwkVSCWRdo97xBpJi/NJ027iYwi2tKBt
 fdMCA+KyFyhAX8jO/lv2imgS5U4ZP9ESq1mmxJQBt0Thb/Rp9s9GIjVULVtD7BzDCkFp
 wKKw==
X-Gm-Message-State: APuU4Z+EvJr3LjH94a9fyQ/psA5QuVfujetWQr0NtVuONEDyT65ggbun
 pEHv/rmujkC/jAAvUdvAihikzouWIDnCbaZLRr7NZGtVMYJxltd1JBGr/rPbhgPE
X-Gm-Gg: AZFdTZdVTUzbTQJZo62+FhSCTTsk28Oj6wNJQHTfcAx59TmSjHwBeZSWHN5QwjJ2MtL
 vwVFeWY+gVQZ1f+hzIKIrMpu6u1ZZRe4eDDUqeDCPgLssudJLyo9ANLqqf/AkabnFCsa27N4rgT
 BEXXA8PErVKlK2+4O6Nwjs2Q39aL7pKs9mbH4fyzg//Lf5m+g/PhZ2/HI/tI3xZnRPUNyI54jIS
 6/cCtKGXMWYu/mteBA3xz7TArQfm6YrmPB2XBBgRPB3klQ54dMeNuDyuUu/WtUfRYgklN5EC821
 iLBKR69fR/mnj50fQ2oFWfPqEPnUqasyIk6H2Zd9ZDad0DWBoadPorcYuVOcMNfEWvjOfYb2wJI
 fOEw9pHGRnl078GEa/wqMn590pzolUG+FFDAiqV3v0HQ6aTqu2goctlReIkbFuoouLxFOrZlAKj
 0422sKPojiirhbSmy3VEeiOuOAr5Z+8K2a/90CVwdlc40oRn27sJjG1ERhMMF/CZ01kgS53aPhb
 dsP0n0xlXI38eHfi+RqC0jJ4o7q2gvV24Jo3awn8jWTJzP//E530eXsTVrOvD2cmsttmJsbePoV
 WkA8SsWqy2Gjduo8MNS4WBOIHgHlv/agsOn2tARkHc9TD0YBodvdmXIccPnznmYTQWYzv6QSFUX
 +4cSH3c3CA4D1zohviJsUij0RgN9B0n0=
X-Received: by 2002:a05:6a21:3a41:b0:3e1:bfb9:55f1 with SMTP id
 adf61e73a8af0-4014e655b0cmr48625577637.53.1796256443264; 
 Wed, 02 Dec 2026 16:07:23 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cff4c1asm22727840a12.15.2026.12.02.16.07.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:07:22 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:07:17 +0000
Subject: [PATCH 06/17] hw/net/msf2-emac: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-1-v1-6-ede819bdf74a@gmail.com>
References: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
In-Reply-To: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x436.google.com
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
msf2_emac_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/msf2-emac.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/net/msf2-emac.c b/hw/net/msf2-emac.c
index 077485c95d..f3bf31d509 100644
--- a/hw/net/msf2-emac.c
+++ b/hw/net/msf2-emac.c
@@ -495,9 +495,9 @@ static ssize_t emac_rx(NetClientState *nc, const uint8_t *buf, size_t size)
     return size;
 }
 
-static void msf2_emac_reset(DeviceState *dev)
+static void msf2_emac_reset_hold(Object *obj, ResetType type)
 {
-    MSF2EmacState *s = MSS_EMAC(dev);
+    MSF2EmacState *s = MSS_EMAC(obj);
 
     msf2_emac_do_reset(s);
 }
@@ -568,9 +568,10 @@ static const VMStateDescription vmstate_msf2_emac = {
 static void msf2_emac_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = msf2_emac_realize;
-    device_class_set_legacy_reset(dc, msf2_emac_reset);
+    rc->phases.hold = msf2_emac_reset_hold;
     dc->vmsd = &vmstate_msf2_emac;
     device_class_set_props(dc, msf2_emac_properties);
 }

-- 
2.53.0


