Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 402E4606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyGHJ7iz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXxAg-00042b-EO; Mon, 30 Nov 2026 03:55:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXxAM-0003yY-Be
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 03:55:18 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXxAK-0001Gg-G7
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 03:55:18 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b567ae3c66so575786a91.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 00:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796028915; x=1796633715; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SxsIrbQsTwiJ6PPZM7/fJjhmRRgQbNugKh4HYEmHDvM=;
 b=RyGHJ7izI8w0NaqzMLRF0/RWWiDkW3wk6JpXyDfsC5W7Wg2YQaN8Z0MrlprVphC5SG
 pa1kIbowBEGOt8xvEEb/maa7ZHr49mVt/xeAzsiQusl2+c4+BgB9zLU1pj1cpbMxe/XE
 nSfHZm5/rw6DbvsuTKuNGr3G9zGq0tPGU5eB07/X4qUb98W4K4n/ZeVEIQR/lYtq8lS/
 gIjXu1melHqvRnqalDNyniTWs5htJ+MQUynv8eiqYLts9Py/jdS4Jp8r20BFJpS32vkJ
 9JlJsg5OVvzPuxPc1TyDNxxuQUksMBDNkb7AVhjPlMY1lfhhzNgYut3yiYjbNnhmFGg0
 TTLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796028915; x=1796633715;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SxsIrbQsTwiJ6PPZM7/fJjhmRRgQbNugKh4HYEmHDvM=;
 b=KMGkh1pzcUxFfx+ZZ9DGPnueUK3ZjZomSms0oYHt/5Ugd9sAgYllyD59Mj48XDnxU/
 VBIwx6PO0TcfvJEEoRmexxZwk4xB6fvLUDWfJtNZshiMBCDd3QLZW58cUvKi3EWnd8lM
 YASraJpIiUGhWos7B1ao+nZET1EeldttbNEqtoNyyb2ELnYQFMMuVrUu31wRGC6+n6jd
 pA6v1vu5ot31GUtLVs5UaWw6g8aA8kBn6OWZ9pyiWHRoCb69uD1fyyLYyaioXwqNWnPi
 so3QUClFQhZMF9t43hO180zGKSQr1nD3FH+KdRTjwNQGepqjWeenFQqZ43S9txKT3VqW
 4WLg==
X-Gm-Message-State: APuU4Z+q1J/AstVKcQYLDyOwr8fV3iVJltGbpNvi1YYjHibG0mXO10v7
 EgB8ldzg9jS2I26T+3eAoE62Hmid7OS53ZJDCeBilqvz366AXIDfKyWM
X-Gm-Gg: AZFdTZdH1AYVdK0p2YNrU/W5kh45ZNGrXVVkFXAiqcVLStvYgan3zjblmcZncK8h8m7
 FOXCyH/d5OYVamT8BFUXY5p0OMAum+q7aR2jTrC9UvaZdGAGjhwg06nWuygISHM+ua+YyPX59AK
 C7NZMahMktQr5H1ondo2+6LKh8cX//67BLVaxZa6pIYt4J3w/NG3EWGLD1TUu+7iot8Zpmyv0bh
 ZUh+C10Sj0baOW1X/E1Lj0jIYn0WkceDsRpYFOJsn9rFKJaHr0ACz6nuE8i7HP/ReyZl15OXGjD
 TX+oaeZFL/jSbXavoT6FX0W6fwlf2Asw8/XHqzwJI1KgX5r+NPHF7A8dyqIYfrvcjD+mNTFZGgh
 amJdmUSFTm8G1KzPHYU8iS2FUI26xNyIjaKYssKFyfmjGUMb8rAh/racvKPexJblBxmPyZdS7nG
 3BT6oZA5B+2sns834+QeehtZqGRRZ/VyLbFQL8rFAIo4FSfPjFf1MB+rvAVHyBxIXH2cgO7MmxE
 EYajNBMSFFFYcUE5EARBqEqHnpqjpB9HjnYd/YM9jhdBah3imI5cUc3Gj3X9gL2tfbTqWzWsCv8
 qg/8TlJrAIuSZRsbx4Au2gjqQAy0fn6BYgYk91gtghYw68Ql+Hh+2o8eMTJAwIB9bFycbXLZgg+
 RDr6IfT09VBSHq6mVxCwY/iP3IPfVp2s=
X-Received: by 2002:a17:90b:4a90:b0:3ab:e588:c295 with SMTP id
 98e67ed59e1d1-3b41c95b542mr20266684a91.42.1796028915013; 
 Mon, 30 Nov 2026 00:55:15 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b776a14sm23967894a91.2.2026.11.30.00.55.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 00:55:14 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 08:55:03 +0000
Subject: [PATCH 2/4] hw/net/rocker/rocker_fp: Use g_new0() instead of
 g_malloc0()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-hw-net-g-new-v1-2-8dfb4ed69875@gmail.com>
References: <20261130-hw-net-g-new-v1-0-8dfb4ed69875@gmail.com>
In-Reply-To: <20261130-hw-net-g-new-v1-0-8dfb4ed69875@gmail.com>
To: qemu-devel@nongnu.org
Cc: Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Jason Wang <jasowangio@gmail.com>, Jiri Pirko <jiri@resnulli.us>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1034.google.com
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

Replace g_malloc0(sizeof(*value)) with typed g_new0(RockerPort, 1).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/rocker/rocker_fp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/net/rocker/rocker_fp.c b/hw/net/rocker/rocker_fp.c
index cb87ff7..95287ee 100644
--- a/hw/net/rocker/rocker_fp.c
+++ b/hw/net/rocker/rocker_fp.c
@@ -53,7 +53,7 @@ bool fp_port_get_link_up(FpPort *port)
 
 RockerPort *fp_port_get_info(FpPort *port)
 {
-    RockerPort *value = g_malloc0(sizeof(*value));
+    RockerPort *value = g_new0(RockerPort, 1);
 
     value->name = g_strdup(port->name);
     value->enabled = port->enabled;

-- 
2.53.0


