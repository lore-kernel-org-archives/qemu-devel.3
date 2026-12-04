Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FDC606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aoTn2iwx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLWa-0004jm-Bb; Fri, 04 Dec 2026 00:08:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWT-0004gC-9d
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:53 -0500
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWH-0002Fc-J6
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:46 -0500
Received: by mail-pg1-x530.google.com with SMTP id
 41be03b00d2f7-cdd9d0c9bbdso414626a12.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796360859; x=1796965659; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YybgaYQHqD0oGrXfsF69J9i35j3OWR5W95siFYeIFrQ=;
 b=aoTn2iwxqyMilUf+P7DzR7kwKJAafTFy5mQg2b9tbRrk9aj5Z4NX0Yo9RXQpeBvLDK
 YTHfM06JcxmgcliA90g3TNkWXEir0lNv5tCStp0mzbsdEU0jUsxT4bQypVeBTMywrV0u
 kWabRI89bUP0Ght+WXi/WP+8vdK150uEMQgxSX1NA0EoXFum2qXeJYp1DakC5G17hR0H
 YY1MwmtFeijl1Fl6LkPAcOqy3cBnMYq7Bj6hJFkjY23kBeoaPs6hJAqWYr2nTQj7AzIE
 oQ4s1x6mRfbotDz2JTExszVjPnnFBdCDOYFqFNz1VahbWAS8Ko4F7b99JOBWJhJIwyMD
 m/5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796360859; x=1796965659;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YybgaYQHqD0oGrXfsF69J9i35j3OWR5W95siFYeIFrQ=;
 b=tAddjG6YEr9wJM8K04X8TjIpckKVLX48mrDIEruJhSkOHzco7067Etdg6whupDU1RZ
 PAnQ5R3VzcQ8maslidm0VoL7T0gKkG+beipl58hJV6TLjpdIr5zgIJIiw39nxWLr6Tzn
 4ntswTAUZyvHc/PIUxDWzrqdLVhX1fNMVEBFzCf5uVR62ZTuzGrqLxhRBk7AbJ5IKkmX
 7QmIw9rRVhVVV4olyibzCZ7WM9VJpTiq9A2c40HYQ1UXOsfXgiNdMhWk6jV5jJY+FEan
 BGdhQc7mpMkOpouqOT+EgELH1GJKWbqDmE8UJgNQEEL0QS9hJ0xy1bXJuC9druvLIY6F
 RGtw==
X-Gm-Message-State: APuU4Z9fgNSs4ny2crWnUWE6tYd1WLhQ9hIwAhs1CnO5kwZPBdyCdg4i
 XuuvviP51ZZa5DfKxGjMb10rvToIpUO6dC2KlOsjuiXtD7lKTcmoq3kTDOMadmN7q8I=
X-Gm-Gg: AZFdTZfQ0j/FoziZmuYJBK1YV/dDTcOGMemnYSWN34c40h4AB7bkYtGfR3Fu4EUUPZV
 Qt0szwJNHHkH7r8rAUdvwv4bHCqE3sW5aLAEmXeKCm+1jK3IrjVEwmNqgebY1+mKmGyvuQISItx
 S20+LOx7Ds7sUyBQfdY1MaI3QALgyE+R2MylNz7pzVc5RE/Dw6V/qK4Fob38jYirsFhSGuZtIY6
 QzJ4TCHMIeuuBC9C9kFvX3UU6vyfzudIEFUY5E9CBRowdqn4YnHpoVxNh/pIRHtw/NniElcu+OV
 6jJ2yv5WUDF//vjDtuHrA9sB1UbVk5rqlCY/lkBXk3A98cJdiEtlI4frpKXZNm4NShitZaCrPSZ
 R6gQCngs9oYXpHs5iWxzUJ+kC4dW0Hd6xNnaw7RxmAiQyo/oscYJkxSrITV7QbFZqa8gVSkimhr
 bIHMPgZ8KqEPLFMFCziUDprh5aRmyiQ7p2zmTz8QL30qdzvfye/gPC3JQ88b1cLsjEawBJ/+bRu
 4nzOhJ1eSaVD5MxDBaWw2Li+B9EthiOaGl1A/65FwWnNQrQ1SXDX+krSXs4KMDW9UAom/JOYCkN
 c01TbwNJXf6I+jdeHeoDHaDkNyyz04lqLKEJvI9Q9YTs1q5F6ymSJOw8UPby9FV3DzdKPyzpfKW
 O5NvnWAQOrX23CZIXFxiYz4X/+JTdjhg=
X-Received: by 2002:a17:90b:37cb:b0:3b0:9a13:c5d5 with SMTP id
 98e67ed59e1d1-3b5e063eccfmr774435a91.16.1796360858795; 
 Thu, 03 Dec 2026 21:07:38 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5dfe8b44asm618263a91.2.2026.12.03.21.07.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:07:38 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:07:34 +0000
Subject: [PATCH 09/13] hw/misc/mps2-scc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-arm-v1-9-7ceccd0579bc@gmail.com>
References: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
In-Reply-To: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::530;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x530.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/mps2-scc.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/mps2-scc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/mps2-scc.c b/hw/misc/mps2-scc.c
index 554b504c72..c838d599dd 100644
--- a/hw/misc/mps2-scc.c
+++ b/hw/misc/mps2-scc.c
@@ -357,9 +357,9 @@ static const MemoryRegionOps mps2_scc_ops = {
     .endianness = DEVICE_LITTLE_ENDIAN,
 };
 
-static void mps2_scc_reset(DeviceState *dev)
+static void mps2_scc_hold_reset(Object *obj, ResetType type)
 {
-    MPS2SCC *s = MPS2_SCC(dev);
+    MPS2SCC *s = MPS2_SCC(obj);
     int i;
 
     trace_mps2_scc_reset();
@@ -470,10 +470,11 @@ static const Property mps2_scc_properties[] = {
 static void mps2_scc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = mps2_scc_realize;
     dc->vmsd = &mps2_scc_vmstate;
-    device_class_set_legacy_reset(dc, mps2_scc_reset);
+    rc->phases.hold = mps2_scc_hold_reset;
     device_class_set_props(dc, mps2_scc_properties);
 }
 

-- 
2.53.0


