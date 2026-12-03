Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C74A1606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rmYqXyT6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYukd-0001TL-8S; Wed, 02 Dec 2026 19:32:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukN-0001QH-0A
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:32:30 -0500
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukK-0004CD-WC
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:32:26 -0500
Received: by mail-pg1-x529.google.com with SMTP id
 41be03b00d2f7-cc758830601so9818495a12.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796257944; x=1796862744; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=om4V0vYPPFbXFVpxIF6bWN2gliCdL66ZYFwzmclBO6c=;
 b=rmYqXyT6P3GQfVR8G4XGfzGOSpL1IZCxczndrdevHapTpxa2ngvK5NGtMDnusoI4AW
 KsYkBUzf2Dn/3q45TrqljPgfbnlaIay1NiSJmZeizRx/+Ap7bK/PNLvlhe/DWLxgBaud
 NN4YFftvWeLa7Xsudbv7N9l6B0HESUpalnCSISZVz2JtcD7YLcllDFAfndRzciU0dB2K
 f/qB0ZA9A62DUO+1ijub+4fsr9ksd4topPluOib0UACnoSG4fVsNFqKHF8Bq2KBu8Ahc
 jjfvIZs7JM4xPghK+h5J96UyPYUdXVk8rumTaX9vEegD49qJbPGeNnPKnl7ezp7k6kwR
 GiPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257944; x=1796862744;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=om4V0vYPPFbXFVpxIF6bWN2gliCdL66ZYFwzmclBO6c=;
 b=PZzaotoORKpb/voug2GoQPpIzXRKHlHD5vpXrdn3doKxJgvyUGOMotLVAabz2jyyY/
 w0JkdwkqK7HzPyx2/9oP0iyHn348Aw0dFoRCwBlGBEqyLf1wOC7pUxPnAFfcs2WrojOd
 ZztiZDxq76+qvHlxmNOH+z9B3Pi8+PgVNNaIbJbv3ENe8T31jzc2/iUEmmwMGUJve+px
 JWmv+E9aj+idlc+v0T89P2j72lJZpCQ7Wm/2AtA/SUXaKs+YfyxceZq3cp3X7emdiNfC
 n/AmigZS/oJknECPLZ3d3hfUGLpaXPqG/nPvEB3hb0gcXm73KRe7LC9lRkfG+94PfIfz
 Pd+Q==
X-Gm-Message-State: APuU4Z/S2FHz0jgE2nJ1uH6WxKk7sF/wcXTdQmd/Ghwob0hWBfyktVIT
 MSj9CZiJNTJ1HfcxTz5EizwBP/K2JvYN6raQcee6OUU0iwMfy3UaOpjimFUAB+F/
X-Gm-Gg: AZFdTZezIujF+pJHTFvjRBxLvRd0BL2o+qmdojY32DTXTBRzJWtdzzaHeGNZuviPSxa
 b/5QMpkI8qrijhSgpKSTta+Hrx6P1+IgU6IB4AKUIwOGiw7ziJp8oN1u1b8Nes/TLjb4Mvk/RTF
 6tHciQ2fCrLIeZbT5Fn7tpxqaHAsZ4L8HISrAMfWkSq4x602GMkpIS4/k2sonKFafeyGyw8W4WZ
 6X+qF42BxsDiyKz/iawiX+l7ddTMeQmjoY0nSacXgkCvVF+uqAC3uaW1SWPEfYkVeaURllghVhC
 JknHOO6EkhftWslzc0ZvoLXphzRrQd8odqO/mG/FvB7RLjfp2Yp8EaDcBLmixgCCFe9qSRqwp15
 S/0b87s3JTVXgPEDY19y3grtQJ1HIG3fTedgraXDQ48ZursUZSDqqn7ZzGfZXedOH7PWf4/qUUe
 Rdb52Ei05wKnA851gm+XDpdjzcHFvLJd0mvnyPxexRL81v1LxXXOxT3a2wqmaOP+5B/r1AvIkUR
 CENbRtSsU4pgt+ghOn1psKYztdfKMNkoO/pHVuW8uLUUDgUck1XYaUx2ruDcDIWQDGnLtwHPSqL
 MZ5XdpPVyO5xCf9RwH4nkR8vtTmeXjy2H8/Hl+N1dO9Mnz6duBTojDfBK3gcwgmcnT1j98ZjvL/
 iM6jpuQwkKN+JelAVkv1/+oSq1rAq5G4=
X-Received: by 2002:a17:90b:17cd:b0:3ab:3384:1a44 with SMTP id
 98e67ed59e1d1-3b41c8fed6cmr41349522a91.12.1796257943446; 
 Wed, 02 Dec 2026 16:32:23 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm31825630a91.3.2026.12.02.16.32.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:32:22 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:32:07 +0000
Subject: [PATCH 3/8] hw/net/imx_fec: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-2-v1-3-3c168a2b31e5@gmail.com>
References: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
In-Reply-To: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, qemu-arm@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, Jiri Pirko <jiri@resnulli.us>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::529;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x529.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
imx_eth_reset_hold(), and trigger soft-reset via device_cold_reset().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/imx_fec.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/hw/net/imx_fec.c b/hw/net/imx_fec.c
index fb8bcd52d2..047011e67d 100644
--- a/hw/net/imx_fec.c
+++ b/hw/net/imx_fec.c
@@ -527,9 +527,9 @@ static void imx_eth_enable_rx(IMXFECState *s, bool flush)
     }
 }
 
-static void imx_eth_reset(DeviceState *d)
+static void imx_eth_reset_hold(Object *obj, ResetType type)
 {
-    IMXFECState *s = IMX_FEC(d);
+    IMXFECState *s = IMX_FEC(obj);
 
     /* Reset the Device */
     memset(s->regs, 0, sizeof(s->regs));
@@ -805,7 +805,8 @@ static void imx_eth_write(void *opaque, hwaddr offset, uint64_t value,
         break;
     case ENET_ECR:
         if (value & ENET_ECR_RESET) {
-            return imx_eth_reset(DEVICE(s));
+            device_cold_reset(DEVICE(s));
+            return;
         }
         s->regs[index] = value;
         if ((s->regs[index] & ENET_ECR_ETHEREN) == 0) {
@@ -1235,9 +1236,10 @@ static const Property imx_eth_properties[] = {
 static void imx_eth_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd    = &vmstate_imx_eth;
-    device_class_set_legacy_reset(dc, imx_eth_reset);
+    rc->phases.hold = imx_eth_reset_hold;
     device_class_set_props(dc, imx_eth_properties);
     dc->realize = imx_eth_realize;
     dc->desc    = "i.MX FEC/ENET Ethernet Controller";

-- 
2.53.0


