Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C344606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G9GaCz9E
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYfOl-000637-Uo; Wed, 02 Dec 2026 03:09:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYfOh-00060J-G8
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:09:03 -0500
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYfOf-0007nu-AB
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:09:03 -0500
Received: by mail-pg1-x52b.google.com with SMTP id
 41be03b00d2f7-cde4b4e936fso5879659a12.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 00:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796198940; x=1796803740; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=X59RhiVPwTsOnqYUrPY3m7XPz6RnxEOrP25yxX0wYd4=;
 b=G9GaCz9EaZNwXZDKtuxsKexwfVfmrPIOZnI7hZhxMCRO8kdBduJKHE16ldlWoH1c1+
 D7+LOSfLHZi0mV49xY393x33Bzu9RVqMRK1MDMuS0mNHURJ1hDIaNJsDwzQB68Exd8Ub
 DNK9Vj0bUpovJNET9OMzURqVK5JVTuBegype6KRZms+4YgZywvsVwuueGzt3JWA51999
 2o680twaGhBsXYkngsNtQHus8xajsVPH9usNg/vEUiF/1ePddhcVtd4a+duq+tu2oUPH
 5qMOOgtGlAH/DuRZwV+n/SAtVp6D+FZ2xmI2WeDM6HaOyaElvMbTvle0vOfiNwhAZa43
 DhNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796198940; x=1796803740;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=X59RhiVPwTsOnqYUrPY3m7XPz6RnxEOrP25yxX0wYd4=;
 b=V6g+fX98ANjUIM1P8pKhiLSsPM48zV9mbDjGJsJomhSirjs+PPgsVprRN9kIEpJKuG
 tDsehsLTssWhlqkS+sDH/bwaF6oX6dkhzndyVpiGzHs9/7bpWFGAHSo5AoCF9HEmrN0H
 uVRDqLlcD345JD46GXiLHWsX4a14o8TQHpOyFeG/sZzdrLv/+DkpMPQ/nTYfUMjNA2j1
 AYHWcWHFZyzjrRPhH3U9ppiy7NgCM3m5sXTnqRx3ASt1MjL+m5bjCWAdP4cUQI0wb8LU
 cZVwxPkdJESiNqtnQNm+Rzbp9YLQFvL0RPXMpjfkM2U6Sm72NiTvVaVNvU/xp77rG+yh
 WRhA==
X-Gm-Message-State: APuU4Z/29wD89EZB+TUd7JHwXRd4Pu8qOBU0zJh569/YeAKjve9t+jWI
 Izgk3gaGMm2mwhVbvi15Dekb9Pm9vQciR/FVTTjKYYkO+0eVmprRtkV4TFP/iiUP
X-Gm-Gg: AZFdTZd8E1iFUASZr70U7yoa4Z/vUjLhpv1vBAWjIUd2Eb3iRhrePNLTyJOt3uQttO6
 +4pjOOKSYEvkvYQx3+VV15FPfrYGQpmafY+Hh219vrTMTiiEGmdWYbAjznpo6p1JCvoS3nAtyge
 N2BTZwWBP6SePwAgR1Bs2xtyhuDZL2e7/wSEd0t5P4YYuLOTKGH0eNJuacx50Pnb+/FrHkKF6jJ
 mY7ZxWa9qp1TjsB2dhQcyu6zu5kR34CzLykjq8K8RSnuLjPd27MBIEWiB887t/vW2msxlsFTNf5
 qVHtVI+DG9azQbCPezoF1/VLX2dk+0dLeYSV1z8laXmaO5/9f8oiA1y+s17DzG4MQEn63tCL2Nl
 r+ZFor6B4/SyPzFV4fhp6deO5OMGrRP3xcy1Ka3cIA/wG4Zo16Ca02gT+k1wIE1yam2nxU3ARLA
 pK5atrbLFmJQFzn7riDX6MBeVsrqs+mWew778bPDy+din1KGXTfi00kUM8Ll0/TgKZZlQi9ui9A
 t6afCEpuxGNIzepK5QlxVs3BvkiDqo3WYQ1ayDKvu+V0BJB3GNnMmfDOQUIU0jTCrKZAZodI+s7
 qStPxH8Rsl2e22JuZvvnMa7/J9E51igrnFNCuOfZoPYiX+3AINTpfLEaGdKMBsa87hP2Hsxpzvf
 uz0qVMm8DqtpwXnQt1KkSnrrRrlCOg3v4FOWam3NrGa1JMou77Qga
X-Received: by 2002:a17:90a:e70c:b0:3a0:d7f2:5a58 with SMTP id
 98e67ed59e1d1-3b41c7bc5a5mr29164236a91.3.1796198939890; 
 Wed, 02 Dec 2026 00:08:59 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b53479b149sm27891374a91.6.2026.12.02.00.08.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:08:59 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:08:57 +0000
Subject: [PATCH 2/4] hw/misc/macio/gpio: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-macio-resettable-v1-2-29edd4e17400@gmail.com>
References: <20261202-macio-resettable-v1-0-29edd4e17400@gmail.com>
In-Reply-To: <20261202-macio-resettable-v1-0-29edd4e17400@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52b.google.com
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
macio_gpio_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/macio/gpio.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/macio/gpio.c b/hw/misc/macio/gpio.c
index ba001f7..1e21b4c 100644
--- a/hw/misc/macio/gpio.c
+++ b/hw/misc/macio/gpio.c
@@ -180,9 +180,9 @@ static const VMStateDescription vmstate_macio_gpio = {
     }
 };
 
-static void macio_gpio_reset(DeviceState *dev)
+static void macio_gpio_reset_hold(Object *obj, ResetType type)
 {
-    MacIOGPIOState *s = MACIO_GPIO(dev);
+    MacIOGPIOState *s = MACIO_GPIO(obj);
 
     /* GPIO 1 is up by default */
     macio_set_gpio(s, 1, true);
@@ -198,8 +198,9 @@ static void macio_gpio_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
     NMIClass *nc = NMI_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
-    device_class_set_legacy_reset(dc, macio_gpio_reset);
+    rc->phases.hold = macio_gpio_reset_hold;
     dc->vmsd = &vmstate_macio_gpio;
     nc->raise_nmi = macio_gpio_nmi;
 }

-- 
2.53.0


