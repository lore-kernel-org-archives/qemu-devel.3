Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C62D606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azQSAqmq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY6CY-0006t6-5I; Mon, 30 Nov 2026 13:34:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY6CL-0006jp-D7
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:34:00 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY6CJ-0008Jo-Rk
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:33:57 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b520f1604fso1862995a91.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 10:33:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796063634; x=1796668434; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fpvlDtl9M+/VidIboEaUImQZRQtEwm0/Z4jDgB4R4bw=;
 b=azQSAqmqakENAGxv++dr9ZVPi/tAj7gGNyUiQ6fLTfiZTg0orKy6K/JXVXGWGvwsBs
 wjgpeG8DnN194nJkXU6yO7nCiTSrY8scBHS7D4/k4iCoEQW36C8R51t7/DrjNXYSN/lg
 akJDl+zBNi4Ht97c+rJTOql3hkYXV//0MTsuBycBo27MP2tPnjeRBruXj+/L6aREi1b0
 WvKIdBLCygAFUhE37QGsjg0ht88SOFAMeBOd1/yjsZZI79yxieEkNTERGJ5jnW1LkK2y
 i8cD91GvvOlCh6JK27cOp9ILbgzZo0PSqdvvTTuIyIXtBzm3KurgaspHhrsypqa7cIA7
 ngtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796063634; x=1796668434;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fpvlDtl9M+/VidIboEaUImQZRQtEwm0/Z4jDgB4R4bw=;
 b=ZhO/bOyYmIQ/MtFy3Q/wokB2ljNwRWPZEN/iCap0Aed4P4JWh2QwsAz23fhz+uwvQ/
 m0nMI5Ja+V60jOiOn7eKfCHOrhSvjxicvc/ZnGstkIyelKBbjAdPkvF/zZNRa/EE48Ge
 tPYNevYhDVAQ6QaoiXZvQ6jlxFr3vV084IPdDJB/gjIwf18z97xFjV2Zv4hNM9UCekxY
 GAr3afcC1B/vHin8VTVptTdp7w1WrQiSM0ACcXCmLlY7AWgXNGq8K8o3g89vs24epH1m
 HvTDZoTnTFjlyFEAiYW+9PcGnsceGE1DLDOB0u7cEhbCbyZocPp/lHEVBRzIKg7sGiEc
 MpaA==
X-Gm-Message-State: APuU4Z+Dg7zmOG1nVrNDMQBMMfxulu7DjYs7tMmts9USCeJncPzVV1T4
 gzxSVoFbYmRZjLt5ow0sQdQqHD053rZsPkXBoGO1HNBZL579PMu65RCv
X-Gm-Gg: AZFdTZfK53/R3jqD02VCRaI0i+QJ+4+LT5g+qWASwmeYp/44b91wGPhJy9ZodJoZsrd
 DeaHfe5yJ269PycTVw0hmRwdDy7pK4XQeVbbhJ6nNPp8NxcFTXDQXnwc8Xb+BqL293gTBUVPDgq
 vXPEfXVM6MWPFKMYTc0EbhYlX7IVMjUW54tvzQj1bxkRKd8GvgoW17T6WV/r5x7qVlNw5DgLHqX
 pHUxyIcdT9bRIGdok05Z+uuIDL7F/idYgV/+ID0ZcujID0I8VLkU0LiOWSJjlB5whRzHc0PqQMn
 Q/3FZ9PFu+z9BDhGI+bahL1KHQOhDJfSy+w0Ol86GYB1NuaeD1QH5T58GVWIVzKFeagyWJj4l0a
 5umDu1+rNqX0B48cUyen65pA03jXq8y2vheHlTla3/rTdHCG6x/j/mHrzhPswkz2hPVepGVV6h2
 lZQ6p+AqqezoTQiymUHHFuPrJjND26s3I/14BdGKifUgISXcA/79wjUj8wKDro43cHWunX1+o/1
 mGrjXZ/zF0fPSLTsSPsh7Pbqr2k1H0s01a8aw1op8OOURTiPFtJUbJ0t0lVjv48yp3eEoDGvda2
 I4TxGEHaLTdUIulyhUq/cv3UaU6e8H4KCNClvFY1bexLRULhTSxjxEuvsuuCAGCFN9Bte6NL/3c
 zvN9za+VmY2W2e9OY5K3drWY3dYy/dOtmsLH0OEjuuPc43TYgRDQI
X-Received: by 2002:a17:90b:4d0a:b0:3b4:1352:6ae with SMTP id
 98e67ed59e1d1-3b41c905981mr32914727a91.30.1796063633915; 
 Mon, 30 Nov 2026 10:33:53 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce0ea3d3402sm2667832a12.14.2026.11.30.10.33.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:33:53 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 18:33:46 +0000
Subject: [PATCH 1/2] hw/hyperv/hyperv: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-hyperv-resettable-v1-1-bc96d292edaa@gmail.com>
References: <20261130-hyperv-resettable-v1-0-bc96d292edaa@gmail.com>
In-Reply-To: <20261130-hyperv-resettable-v1-0-bc96d292edaa@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Maciej S. Szmigiero" <maciej.szmigiero@oracle.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102d.google.com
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

Replace the transitional device_class_set_legacy_reset() wrapper with
the ResettableClass interface by implementing the hold phase in
synic_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/hyperv/hyperv.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/hw/hyperv/hyperv.c b/hw/hyperv/hyperv.c
index 900ff80..4c0380e 100644
--- a/hw/hyperv/hyperv.c
+++ b/hw/hyperv/hyperv.c
@@ -131,9 +131,9 @@ static void synic_realize(DeviceState *dev, Error **errp)
     g_free(eventp_name);
 }
 
-static void synic_reset(DeviceState *dev)
+static void synic_reset_hold(Object *obj, ResetType type)
 {
-    SynICState *synic = SYNIC(dev);
+    SynICState *synic = SYNIC(obj);
     memset(synic->msg_page, 0, sizeof(*synic->msg_page));
     memset(synic->event_page, 0, sizeof(*synic->event_page));
     synic_update(synic, false, 0, 0);
@@ -145,7 +145,7 @@ static void synic_class_init(ObjectClass *klass, const void *data)
     DeviceClass *dc = DEVICE_CLASS(klass);
 
     dc->realize = synic_realize;
-    device_class_set_legacy_reset(dc, synic_reset);
+    RESETTABLE_CLASS(klass)->phases.hold = synic_reset_hold;
     dc->user_creatable = false;
 }
 

-- 
2.53.0


