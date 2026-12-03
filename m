Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E6D4606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irg1kA0p
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYuME-0003ka-Ao; Wed, 02 Dec 2026 19:07:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuM7-0003hx-Rp
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:24 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuM5-00058z-Oc
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:23 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8d2d4cdb478so3268716b3a.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796256440; x=1796861240; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xenVikXAin1arj3OFjxXMP2jAejZvJO0FMTwXrQqjn0=;
 b=irg1kA0pnMPNGz3zBhSonqIYAwX256Wnj9EXAjC59vM5JC6GIwOhtlmgh2WowxJas3
 Vjdoh16FmrFGDobfiNS8YQTRKUbpeq9o+0jFbFfi0wfkocueDAL4xqgbF+/VNrxCb0RQ
 1xv9gdTfR09MPBz6AEXuBEqjJVIgSnedg2rM2h5dGdz1UOg5OLkEjN5Rx3BLr3it7qKu
 yIg/DJhrPjIaO/QM8nWKju1PDOmDzAi3qkWadchTesxUevx9h4xkaMh0VkzzVoILWafF
 7CgvRcBGgqRAmVR+mozKyaTOZD5Ih9kjIf0Yan6kDp/i5ELE8oxHTu1MfmcNJHgZe+yW
 wPUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796256440; x=1796861240;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xenVikXAin1arj3OFjxXMP2jAejZvJO0FMTwXrQqjn0=;
 b=YBCSKCR+jsRDsma568gHLbZ5fmKu/FTffn9vM0MPkqIsroLEl1MmGBXIK0ptDWDHOd
 L8Oow7ueTL70kfGdu85o4h9JkCR98YkkxwBpQHr4Yl4hFuivMDAFONFBdjxVmrS4jFeY
 fk+JKelgc86KRWjEbx3WtkfjqpJZJjjB9fLlAh/xHguPxFjypRCUcVIKb5A/Pow6niHG
 htBvZlLX+uq5Svs5FIx3Qu7uzmqg0x3WWzuz5VRl99FP8WBhWbzVxgu5r+TtgLYcDrnB
 4M0V4horq5+ROu6zl5OPEmPlzBxpJiHOY67caoFzVJ55ALbzaG2eFjg/krK7WqHlg2Aw
 F/Lg==
X-Gm-Message-State: APuU4Z+x2gartFEbyr76cD2+R4hhoPzvEhQ0gRkeYBjsPC7oYj80If1m
 Px8yT2sGyCUkhXyDNVrmQykF88y0YXSdQw6oNN2SxI2y3WLCpcLXBvUv0k+4GanA
X-Gm-Gg: AZFdTZcDKQhQXnpCTQdW5Rl28i5E/Zj3l4FNGgOIxTj8uS/v/XHL4tM80C1kj8U6qfj
 ZVT5e8PV4yjXawfzp29SbGCv6GwpxaHgNeOtMXf/2+WG6QhqvIh1rC0iVjgOrLTwu3BZH+sUBkQ
 MWR7wGat8XH0VAvYJIvw9t7gGA13P7gwrVtYYqDlWE5clYDEItKH7i1nxcJOTusFUDhHc443iUU
 Ww0Pox02Zxhdn6mKALWzAz85m4A93C3WXZrmA9qKg1I+7jb6rq1OM4YJwEUZhOVaojz6hvYaBv6
 Q0nefllEMc1L5++MiyQvBpftr1IDqmVFhoB7ixLMlERcgiMKZaUyfOqVBZFoW0o6GF9Ydl2bAP/
 WMkMFl5Ri6OgmBB7vPTgzg6cM9xxuUX+e0auZNvyUjqoRKqNHeI1fnxFj8XPIFKPmLHvp5I6ah/
 ORtbobXRHxR+tNeoUSg1Sfw3xcwtSMQyhlqLCY+yJfelE3ohVhWMzpEPWHGBxt7g40eqOvC/CgR
 SFCNwjCzm7mLEdXTdRpgaQIRk5snU7QJYF1hm2YQh+lzVtbmus3DMLiArxDUmG/gTGZi52whzQ9
 wesbhX4mJ+h79LvW3l0sp1cVkcpdXPahZbuwC8gLwgRbWgxd5lxqu9aYY/pjT3jOZMRFjQNpYmq
 hQXo1XhcJwf8pCpFmicmKJ3QHQ1y2Occ=
X-Received: by 2002:a17:90b:134e:b0:3b3:c2bf:de33 with SMTP id
 98e67ed59e1d1-3b41c93a017mr41667892a91.40.1796256439812; 
 Wed, 02 Dec 2026 16:07:19 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cff4c1asm22727840a12.15.2026.12.02.16.07.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:07:19 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:07:13 +0000
Subject: [PATCH 02/17] hw/net/dp8393x: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-1-v1-2-ede819bdf74a@gmail.com>
References: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
In-Reply-To: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x433.google.com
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
dp8393x_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/dp8393x.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/net/dp8393x.c b/hw/net/dp8393x.c
index 5b611fcbbe..ff44f649e9 100644
--- a/hw/net/dp8393x.c
+++ b/hw/net/dp8393x.c
@@ -861,9 +861,9 @@ done:
     return pkt_size;
 }
 
-static void dp8393x_reset(DeviceState *dev)
+static void dp8393x_reset_hold(Object *obj, ResetType type)
 {
-    dp8393xState *s = DP8393X(dev);
+    dp8393xState *s = DP8393X(obj);
     timer_del(s->watchdog);
 
     memset(s->regs, 0, sizeof(s->regs));
@@ -942,10 +942,11 @@ static const Property dp8393x_properties[] = {
 static void dp8393x_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     set_bit(DEVICE_CATEGORY_NETWORK, dc->categories);
     dc->realize = dp8393x_realize;
-    device_class_set_legacy_reset(dc, dp8393x_reset);
+    rc->phases.hold = dp8393x_reset_hold;
     dc->vmsd = &vmstate_dp8393x;
     device_class_set_props(dc, dp8393x_properties);
 }

-- 
2.53.0


