Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A749606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=buqwtVYK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLdt-0002X3-Ek; Fri, 04 Dec 2026 00:15:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd5-000264-HI
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:14:43 -0500
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd3-0007LY-D9
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:14:42 -0500
Received: by mail-pg1-x52e.google.com with SMTP id
 41be03b00d2f7-cdebab6fdb3so290040a12.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:14:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361280; x=1796966080; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kR8ywbqX1B9Kz4zSle28o/gLyvQA1jZdL72gUFiCzjk=;
 b=buqwtVYKZgIM/vKuJUNzJTm4TbYAL5tzhp6zCzjKBv1WTFzJSKlJTPR+hsPm2RWrrW
 94omfM2cIdyvKfk4x3nqNWX1uUD2ORuxtgL4a4h+rQgbAS4XyW1BqTi8WyPih2f54eNL
 qxl5fjBPEa4YnOYrBGv/cePeQf8ZeU/1k4e97S9P2LW0XOEqgOWuNy67XWQLdAYgsjQ6
 oTgVYbil6SAMbdQinNTLkS9OVvIQOTtUR/albq3eX/NxAyl4+95f0tP6k2C/2eNx1py1
 K9kRkIHNxdrpsC2Mw+cBvA5JfebOtVLwCeRppVyz4kcnYLcu4hsunaJuCip0UqsAIC9A
 KbkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361280; x=1796966080;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kR8ywbqX1B9Kz4zSle28o/gLyvQA1jZdL72gUFiCzjk=;
 b=ETLduo2OZ899GY+eRWhZuhOAHMRyfsFAArvOqVpLySTzwLiUXxNNSTefXPPR+hkc/H
 APzEHBQ9Lcw12lOsqUdBYfnMcs0UMTn9Mr+XS8Bqn+430dWyPU8Akf+GiK2AjIL2OYRq
 O5In+X2NvTI0uaKq2ieT+N4y5NLjI1oS2V2s8C1RE1E2eS8anWbxO6FXPpGRea/Ecy0O
 K22YCfYE9dhSmmMykMGL1mdHnzD6yDYTXko77+IhhJA250pT3XNC+UQXXW/GnV20dHr3
 g+FS1Yce09c5kBCDK3ZhiGth+3D3EZR+/ZXxDe2Y+U/iWrbaRu0DAWlWeUprgwwKkupm
 U01g==
X-Gm-Message-State: APuU4Z9neewepwykfEVY9EY9t9wTGYqoFTaaf7wKb3qdN5I67FnaSlqU
 IZv/9Q3bG3o7VsDulCjwGbn0p8FILvK2PXHjSFORFiYps71aAgNqCCJb
X-Gm-Gg: AZFdTZdYBF6DlDg99uo07mJIphoV4DQ37aMEcp6IHvxe7ZHC3aW/wIw54NlhTsfTDI6
 wz6ARpV69ucoB+Vqn/34XBXnNjhCoOmLE6C4GQ0dwCJH0HWQZFgEC73X3RrKI4fxfNb/sHAha9o
 neaSiNQFkKi9sL8VHjcljvvU0n8vpm9Cvw7m4jvRtpQSuCnyeGG7rWqWpEv5Xe1YeANVPrCR/o+
 VddO57tUffi3bPMBPdW4NT7E5GllH04POfsqahuP6Caade85oNeQAJT1MG74//gf7vJQF4W3j78
 5NZsvT+fJH3Jq8coxUJw9PK0c3QvBKynLtL1GJ+1vZg0t/ReSezDP5Kov+QFo6oWOuB2Jcf5w8d
 X/foNLqjLQqoy9D99Aj5EFN8vdhWr/VZY1341su25tViYWxL5kDDqqBaluX5a6mlb68IVzf8WY6
 4CEahK5y5u/xqpZ0m3A9QwjhCabqZbdS2nSYvnmz5YkZEt5H5KpjW6QcpAVZcitNXHK5wFdtCsN
 sEJlVsBdwculccBlNArO0bLn+q1OaJCCRt5Jk7sr759av7EF4mMay9E0Sl8o+yRZFBMkPWdzdat
 zHoPis63MiSJJNEs68EXHqjXpQRVxbveRbas3YDQcC1fO96yaYucYkmTpCmkVNXSs1VpemY8AK2
 sWWoPVn/FAY6WuwVEcqBsqG6nIxRZUYrQ
X-Received: by 2002:a17:90b:4acf:b0:3a4:b0a1:c7ed with SMTP id
 98e67ed59e1d1-3b5e06024a0mr738218a91.13.1796361279788; 
 Thu, 03 Dec 2026 21:14:39 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc54cc1sm1900937a91.12.2026.12.03.21.14.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:14:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:14:33 +0000
Subject: [PATCH 09/11] hw/misc/imx8mp_analog: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-imx-v1-9-d823041d98b1@gmail.com>
References: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
In-Reply-To: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52e.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/imx8mp_analog.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/imx8mp_analog.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/imx8mp_analog.c b/hw/misc/imx8mp_analog.c
index 592512071c..642c71233d 100644
--- a/hw/misc/imx8mp_analog.c
+++ b/hw/misc/imx8mp_analog.c
@@ -17,9 +17,9 @@
 
 #define ANALOG_PLL_LOCK BIT(31)
 
-static void imx8mp_analog_reset(DeviceState *dev)
+static void imx8mp_analog_hold_reset(Object *obj, ResetType type)
 {
-    IMX8MPAnalogState *s = IMX8MP_ANALOG(dev);
+    IMX8MPAnalogState *s = IMX8MP_ANALOG(obj);
 
     memset(s->analog, 0, sizeof(s->analog));
 
@@ -150,8 +150,9 @@ static const Property imx8mp_analog_properties[] = {
 static void imx8mp_analog_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, imx8mp_analog_reset);
+    rc->phases.hold = imx8mp_analog_hold_reset;
     device_class_set_props(dc, imx8mp_analog_properties);
     dc->vmsd  = &imx8mp_analog_vmstate;
     dc->desc  = "i.MX 8M Plus Analog Module";

-- 
2.53.0


