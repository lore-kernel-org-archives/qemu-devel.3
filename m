Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9346606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=njFb2HRC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZM0j-0004sd-Tk; Fri, 04 Dec 2026 00:39:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM0i-0004s1-CW
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:39:08 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM0g-0001pZ-N4
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:39:08 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f0634667aaso9946455ad.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362745; x=1796967545; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pR18npG9AEHixuMHbBmWK5WNovtKvdkOWYBQk+pMemk=;
 b=njFb2HRCrBQp1SmIBxEu1y2uRd3iJR2Y1xetOE7JvHI36OXVXbqMkiN/tDTXw5W4uA
 85g6gC53KSIaBNkSmC2l92/bP/m0OpqvR5U2N6T+V2oro37VViO7VLmsWMarXkg5EVuq
 thiOCwgX/ascWYziHHBVes7bs9Fti+Rt55/wovaY8pmY8N1Ei2/MH53kyKTtKbxlHXUn
 VuKmLMrHv+IjaQl55N5PSiWFlxzPDxDD6hydkFhJqyTFgb1sO3WGXRy4wVbOzTlr2JgE
 p9dKVuPXxOVszJH1J3zSdfu7eCbDssy1ubxn9j1q7+UQKSUaBuGA2ThOAN8TjxTizor6
 CWsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362745; x=1796967545;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pR18npG9AEHixuMHbBmWK5WNovtKvdkOWYBQk+pMemk=;
 b=FR/vkw2mMrj+4Znggufstiwqvp8WTT6OwSfsANjY1eH6yzazAJXSnGNBk3Uw9u6TMT
 2/N1+0hdbp7SuDroKgp6lE7tjfK/4ekvzkQFkXOdi0/7dFibBkuKefnGSirjVEd5S4Pt
 uWibNQo9cB7LcOAsSrcwBhy/PnLJsCRpzJPufDqdGSoYNVZloNDGBKtrQmg3S7BBdFjj
 x1BGj+kaEm/vdaLVuyVXEfoMbLXZS9Iap79zKwwDNRO/SSnyVUQR4hP60+ku+VupyT9/
 wiywK6hOiE2fWMg3c8bgXUjYokC8F1LvcGKN9l8+C0ZgJUgbFsOkaKWqdsMlEqxBdepy
 HHZw==
X-Gm-Message-State: APuU4Z+TZxf02F9etZzbnl0QYc+eOokuVyn54aQrQj9ia/TnPb2zORcl
 sPxzVY8Nw1WGfVRfjdElDB1zpeqG90b7vsvXbYLYTwJXMgPVJMPGeaIabdWc/VfgN7M=
X-Gm-Gg: AZFdTZcu2babyHpJAlHERkOVtPEiWtVCFA6GeU1ZzB55ejZitRu/jq5jE83hEAby5vV
 CKj0jrZvQtr9Hwivi657ZLUFzd4ctDe7tg1WTKuH43j0JGgvacHr1EMr8c6DLD5MGbGbh8wZojc
 tCE4wazR7K7yq8BwzhAxkT89z35U6NV2V6UFW1ZJwbb8BKupwB3kezoWnH7mBUWhyB4xOPrtIoA
 EFc0zR5Deldf20z3l8lXsruhxT71DrZOeYGnltG2yo0b34RcaMYhyzWGnqRqwNmUKnvqWwIjDZ7
 OzyAgrnB2T4fVRjEa8rzrlJPYncnPzXX+zIgMfUkIsP577ubw5XMpCIJ+4bUB3c01RKyN1iLp89
 xHbaW/jXGKewQoHF81gq/ICupnLTEsAwPAVXIM/CFrxSOy3TnP71Fzu19HC9pp5o4Qy3K4W9Fdh
 gbe37oZKKD1c7nAV36pMJl4ppKke+wqVPuSnZVpFlie5h16tH0U+JWlgJyEQquRNt+nrJcSFM0n
 YE34wTLM8OJBwsKW/hEEKn5bbr7hOW/BQPaXQMaWluHZ2tGjWWQW+ReYgr7ktrs+dzox4ELph8w
 CQiOepB9ihuzFqxi6BjgCFR7hs59XpWp/v2WRt+sGHgx9v899Io/lzJfTtwB00xNl6nOZ4+wFjC
 5v8iyGD5WBrwMBGKNR+6xUJAOw+HBIvya
X-Received: by 2002:a17:903:b86:b0:2ea:1e40:624 with SMTP id
 d9443c01a7336-2f1ba281149mr6168045ad.17.1796362745029; 
 Thu, 03 Dec 2026 21:39:05 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b791d29dsm4914605ad.37.2026.12.03.21.39.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:39:04 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:39:02 +0000
Subject: [PATCH 5/6] hw/misc/virt_ctrl: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-sparc-legacy-v1-5-3a86120ae537@gmail.com>
References: <20261204-misc-resettable-sparc-legacy-v1-0-3a86120ae537@gmail.com>
In-Reply-To: <20261204-misc-resettable-sparc-legacy-v1-0-3a86120ae537@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, Michael Rolnik <mrolnik@gmail.com>, 
 Laurent Vivier <laurent@vivier.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62c.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/virt_ctrl.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/virt_ctrl.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/virt_ctrl.c b/hw/misc/virt_ctrl.c
index 9b82e97ffd..6b35860233 100644
--- a/hw/misc/virt_ctrl.c
+++ b/hw/misc/virt_ctrl.c
@@ -87,9 +87,9 @@ static const MemoryRegionOps virt_ctrl_ops = {
     .impl.max_access_size = 4,
 };
 
-static void virt_ctrl_reset(DeviceState *dev)
+static void virt_ctrl_hold_reset(Object *obj, ResetType type)
 {
-    VirtCtrlState *s = VIRT_CTRL(dev);
+    VirtCtrlState *s = VIRT_CTRL(obj);
 
     trace_virt_ctrl_reset(s);
 }
@@ -128,8 +128,9 @@ static void virt_ctrl_instance_init(Object *obj)
 static void virt_ctrl_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
-    device_class_set_legacy_reset(dc, virt_ctrl_reset);
+    rc->phases.hold = virt_ctrl_hold_reset;
     dc->realize = virt_ctrl_realize;
     dc->vmsd = &vmstate_virt_ctrl;
 }

-- 
2.53.0


