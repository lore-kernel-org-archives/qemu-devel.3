Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9377E606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DAkIPR57
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYyeb-0008MU-0w; Wed, 02 Dec 2026 23:42:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyeZ-0008Lg-Ch
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:42:43 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyeX-0003cz-0M
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:42:43 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f0464dd6b6so85295585ad.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796272959; x=1796877759; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zMyOn3jlVtFzqGlGoofJ66YRsmr0JxAG6BZXmPIE9iU=;
 b=DAkIPR57CyWLTh3a5BXaQBDOlxW8+yrSt5yH81yX5uiibFLBIsBcF2pq4DCKJTX9qQ
 2/hwaAFtiyUqLw3GA64RZhO5XRu6dYRuqdlOHnwIEMf9Y9kj/J+c+sPyAfxb6v/3xeNm
 S2gzWEBLPxP1zZQl2xY8m5ig2e+gbU5NGMKZ1QSDKqwwZck40VHfXKDLRyUuBPt3Cw82
 8+8AQ2Nr8fTrulxcV2nmcB3ImjKboV7A1oxhKDPgMXnLrkkWNvyO3xvJRDcbDMJ8Dn10
 gud9HKGI9qHB9NxK44XQQEuNypiojzglMEPN7BS2SVUu0tjDeYN2FA7+O68oCIeqTWf7
 NfEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796272959; x=1796877759;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zMyOn3jlVtFzqGlGoofJ66YRsmr0JxAG6BZXmPIE9iU=;
 b=YqbMPWUai1cECpn9x9IA7hQBXzbIkkjUF9ZS37qi4Z04QltC8KmeGkR1xkV6iSBaAg
 OmmP79kUh+B02yC8pJzlQ/V4ypHJIkyW7GhVy9fxAAj5sbdf0LRGC2QfR0QSynb7AW88
 BLhhUvCs+/C7DSbTnrZLjIO7dNHEXA6+MRg6WDAqr6ypIf3+G3ZTxLvO0yLi9+cjokDi
 uEnl+dkiXTfP4B+hdaT8jjr2uWeYYG/ykd+zB2BxZ4gvVDWElNoZ2nvlMvbOECAqBu+j
 ZueuxZLWux6r1lnpTyvj6NDVJqHCTcgS5b6dw5DHJtV63aktN2Wc87lA83J+AOwvyqyY
 b4jg==
X-Gm-Message-State: APuU4Z/cQwx4GOOvNec/Zi/Id5flIodwr62HNDN14ZEhl6fRB5D77WVN
 kDhbPBE450K+uGO5pTl5rlwH4vtP9RqcyDeHapjGbIep73MvA9/cQlKz
X-Gm-Gg: AZFdTZdmpXYt5AMyfosVVJWy+3ibv4PBeku4mNCmAM88d4ZD2Z7gZzbZmIuTRvJHNfk
 8v683X7KzdlbYgrtvXDK87/OsFPSSNu8QFsxqsXcOiW+gI0gAMm5w70jQaDYpukq1RY1EoCgyrQ
 CUevyBXXTHbduPyrzPskvsAJRbTpn3cC+hJqtxiHdsrdHUqjyrk2uYLXPwpsF3Mvz8KJjdwvQaR
 sBvyTRurxk6NRXu1Qb1arufBn1PKsjr5cpCMsSWOE+973/paE0M9Hr+U7ed5X4jclsTWOi1CcrJ
 d5/xSqCgooqoVL81wNtg8gTgyHg+3KYc2vKmdgKhTAOlCrmXGPKaZLDI0sZxV861+pbM5DQkr5E
 mvBmvZqiALJqgMRCMRL18/SL3V4OK9/ow1EGiFZ9FWMtIDrAjH39c+tv7qb4Er5BwqvsE9PP3sY
 rD9EbXh4q4XXKBbo6cQad0GAALR65iZJNts/rfOtJtyPfpzO2pEMJVLVghCUrYrAn4RMf3pU8zr
 ZkLqeftXEr6P1GXJSWAlvZX6ZC8hsY/8jdQ7KuiZ69657nxiMQ/tVhgWQU3IULRH96AEzyO9f65
 kzcv79YAVHh7jKDwCDihbAr71Culyr7iCZnmwDRT6weFSl+3tEUsvzACeKV3u7qVi0o5Fjq/Xnl
 RjeblOasZvomngCieNrkKPbpcX/whM/U=
X-Received: by 2002:a17:903:2f87:b0:2ef:e285:7085 with SMTP id
 d9443c01a7336-2f03f1b1946mr431269455ad.44.1796272959551; 
 Wed, 02 Dec 2026 20:42:39 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84285sm209716735ad.3.2026.12.02.20.42.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:42:38 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:42:36 +0000
Subject: [PATCH 1/3] hw/timer/avr_timer16: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-special-v1-1-61187aacc811@gmail.com>
References: <20261203-reset-timer-special-v1-0-61187aacc811@gmail.com>
In-Reply-To: <20261203-reset-timer-special-v1-0-61187aacc811@gmail.com>
To: qemu-devel@nongnu.org
Cc: Michael Rolnik <mrolnik@gmail.com>, 
 Antony Pavlov <antonynpavlov@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x629.google.com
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

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/avr_timer16.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/timer/avr_timer16.c b/hw/timer/avr_timer16.c
index 1a65a61ed2..77225b5305 100644
--- a/hw/timer/avr_timer16.c
+++ b/hw/timer/avr_timer16.c
@@ -294,9 +294,9 @@ static void avr_timer16_interrupt(void *opaque)
     avr_timer16_set_alarm(t16);
 }
 
-static void avr_timer16_reset(DeviceState *dev)
+static void avr_timer16_hold_reset(Object *obj, ResetType type)
 {
-    AVRTimer16State *t16 = AVR_TIMER16(dev);
+    AVRTimer16State *t16 = AVR_TIMER16(obj);
 
     avr_timer16_clock_reset(t16);
     avr_timer16_clksrc_update(t16);
@@ -555,7 +555,7 @@ static void avr_timer16_pr(void *opaque, int irq, int level)
     s->enabled = !level;
 
     if (!s->enabled) {
-        avr_timer16_reset(DEVICE(s));
+        device_cold_reset(DEVICE(s));
     }
 }
 
@@ -598,8 +598,9 @@ static void avr_timer16_realize(DeviceState *dev, Error **errp)
 static void avr_timer16_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, avr_timer16_reset);
+    rc->phases.hold = avr_timer16_hold_reset;
     dc->realize = avr_timer16_realize;
     device_class_set_props(dc, avr_timer16_properties);
 }

-- 
2.53.0


