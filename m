Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55DA5606A33A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L+FV8ULZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXz72-0003ax-Fu; Mon, 30 Nov 2026 06:00:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXz71-0003aP-P1
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 05:59:59 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXz70-0006oO-6R
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 05:59:59 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b3fb193c03so4428938a91.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 02:59:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796036396; x=1796641196; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YAIshZ8RQ8XPd5PBujciubyDTXKdhQJn6HWbQJLEgng=;
 b=L+FV8ULZzMT42KnasB0o7c7f2MffkanP/cEiZG+tdaaljFDCDaXCiBeVFFwt5F0B1L
 8kE5tOgpdhaVwbCGvNLb1WWw6CkPu/qKDyK/dVWis3TcBV2TUdA2z4fy+t15qP+IHjKj
 JRHsKnEekrJNIKWu6sC6c1aGAEduA4lRJalOlEeYLSv3fMDT7wESewWdKN86QJ47NKrr
 NzODLKR9DwQNx1fOTxBkjvQgg1NlmeqRTmVZup0asoRf2hcVFJA9VeiKUNjiaGcQz+gb
 MqZ8te1Ugysnv1LMbKvrzFgpYvOhE9blxoi0Z6pU0TCwDHMkSIsKGPUwWiVVLjPb3vEN
 amzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796036396; x=1796641196;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YAIshZ8RQ8XPd5PBujciubyDTXKdhQJn6HWbQJLEgng=;
 b=dR2k93OxeQc+Qsauk0Aqdj0gNLa1zaCW+G08r85kfoC2s2c8V1H0sRLZSO+dr0yOYB
 TFBf3BjWNABzcReX50hWWYbHpzARM+95/NmAhfg+jTL4YbwxBKVgW1N4sxpwWuRbtgm1
 EVlJmK2QUl7RgpdSRP8V1ulDqLsr2+FucDndyk0UHhJY97JN6twTmvzfP53Yg+MYs/70
 Mb+iQvUyhdbCMXC8aFid0smv7kAmlH2jdlJq2C+c+C18y96Er76NizDHHxMD3wEqluV8
 ZmYByLBnmyRW0AXzTg7ELCWl5IqRXSJrbLRvZ3Q6p+gJhOO69CvCWCx6oUAgcHl0r08y
 rcsw==
X-Gm-Message-State: APuU4Z+pVPLbh4pnK1/0XTKTCneRWmFhZn4lgksnEXjwxn5YS4V0m7sf
 A7qbyva5kTAxCg91C5MpZK7wFGbWIHlsPFqt1rTSeU4JM98+0ngw4Fsc
X-Gm-Gg: AZFdTZdthYuY6zBMWEEMOQCBU20YNyzN6g6oGmj1SNxxblmWnjLDLP40ZhN2g3eHg4/
 QzeFbVyFp7zyHsTVn5BHWRNshfqnXLd5RuPV6y1zMzZ6AHvjXkdeIgR5GG+aBKV+utNVVRf7J+P
 7xyE/VLgzSMcqlGKz7XBDCpJbM5pY2Lr94Tm7tTlpnawYcm/A5w0xxKswkZzIusN8oJJHux25eV
 4Q3CMM6AlIryT1dDyTujaFb0a9ojBzEdFvGIIRdWJbZTGjE1Ne4cirT060kfKy6uvgFe0C7Ax/S
 Sxxv0JP9Tcf7hhjznzokiA1aSpStxLhicw/JHB8slZKCAQOJtqyqi/K5jLLhgRqtLqC8O9qCGnb
 FOsGi+e/FDRAHHsgNhXy7diAtLLGOn2kSAAVFs5pUO3IZa/jV44Kl/MKaisbrSjZiVuZH0++zWU
 +wkuQLaWcgLUyzHi5e1Ktt6UbvbwDxLGam4/r8Bs/0o6do21u4o7J9j36dOR4J5AW/RmW32OWFH
 49Yn+sUrpecCEpdM23UsLCFK/B04lV5YlfP0t3wVy/1Xf+BoFRiN7MIzxqV+0EhhABTqtxzmw0a
 slyHlRAjacb4s96y70OrtIBpZRhc27tL01Tl6q6F7eQVgSEg+RoHbHkdGUmokI5Of+DoHljoxuC
 CQm48m2NpPWj/37wHeuplNmKsYtqoPP8=
X-Received: by 2002:a17:90b:4b8b:b0:3b3:b9e4:e3ed with SMTP id
 98e67ed59e1d1-3b41cb47a0cmr30704907a91.63.1796036395809; 
 Mon, 30 Nov 2026 02:59:55 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41ad0b52dsm55899075a91.5.2026.11.30.02.59.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 02:59:55 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 10:59:53 +0000
Subject: [PATCH 1/3] hw/tpm/tpm_tis_i2c: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-b4-tpm-resettable-v1-1-8222931a1f92@gmail.com>
References: <20261130-b4-tpm-resettable-v1-0-8222931a1f92@gmail.com>
In-Reply-To: <20261130-b4-tpm-resettable-v1-0-8222931a1f92@gmail.com>
To: qemu-devel@nongnu.org
Cc: Stefan Berger <stefanb@linux.vnet.ibm.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102e.google.com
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
tpm_tis_i2c_reset_hold().

Also drop the void return statement on tpm_tis_reset().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/tpm/tpm_tis_i2c.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/tpm/tpm_tis_i2c.c b/hw/tpm/tpm_tis_i2c.c
index 302296a..82a956b 100644
--- a/hw/tpm/tpm_tis_i2c.c
+++ b/hw/tpm/tpm_tis_i2c.c
@@ -513,9 +513,9 @@ static void tpm_tis_i2c_realizefn(DeviceState *dev, Error **errp)
     }
 }
 
-static void tpm_tis_i2c_reset(DeviceState *dev)
+static void tpm_tis_i2c_reset_hold(Object *obj, ResetType type)
 {
-    TPMStateI2C *i2cst = TPM_TIS_I2C(dev);
+    TPMStateI2C *i2cst = TPM_TIS_I2C(obj);
     TPMState *s = &i2cst->state;
 
     tpm_tis_i2c_clear_data(i2cst);
@@ -523,7 +523,7 @@ static void tpm_tis_i2c_reset(DeviceState *dev)
     i2cst->csum_enable = 0;
     i2cst->loc_sel = 0x00;
 
-    return tpm_tis_reset(s, false);
+    tpm_tis_reset(s, false);
 }
 
 static void tpm_tis_i2c_class_init(ObjectClass *klass, const void *data)
@@ -531,9 +531,10 @@ static void tpm_tis_i2c_class_init(ObjectClass *klass, const void *data)
     DeviceClass *dc = DEVICE_CLASS(klass);
     I2CSlaveClass *k = I2C_SLAVE_CLASS(klass);
     TPMIfClass *tc = TPM_IF_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = tpm_tis_i2c_realizefn;
-    device_class_set_legacy_reset(dc, tpm_tis_i2c_reset);
+    rc->phases.hold = tpm_tis_i2c_reset_hold;
     dc->vmsd = &vmstate_tpm_tis_i2c;
     device_class_set_props(dc, tpm_tis_i2c_properties);
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);

-- 
2.53.0


