Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D8B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CuU8c8Va
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPcb-0006Nh-Kk; Tue, 01 Dec 2026 10:18:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPbM-0005tH-HY
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:17:05 -0500
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPbC-0003g4-Uu
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:16:59 -0500
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-cc4aa18f9afso4809163a12.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796138211; x=1796743011; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dxe/JKFSq5t1Mrl6NNDwSWGIAOyWZC1v/5ThTAcRwRE=;
 b=CuU8c8Va/sSTEkgqts3+6F0m4uLd9bdc/KCeIXVj10r0rgbdvEp6uZWxxZRJy3IGhb
 SjtLW7ufbb0IIcJNoOuYbhWBwEvBI5+m23hsZF5g+wsxD7bvtDRurpwIzvX5IumoPoKo
 UVSLizn2SVoybwLBjZlZKi7mw9e12HA+f5N9Y/a4XcDCV8CD86BjKUqKOT18zvVWuB1Q
 SdWIzDRuxz7zDuwbZDoUBRdsltUlmFvSszbQaG4q6uWt3luZwg2eokGJtDzUk9Xm198W
 jH7w6mrJ4Az9Ppo+I1NCJCfCV+XjIfIBD9PJp2AJkW+a8OUauUHaAC7h7hRLccZ6ln33
 5uSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796138211; x=1796743011;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dxe/JKFSq5t1Mrl6NNDwSWGIAOyWZC1v/5ThTAcRwRE=;
 b=Op5ESuvV/lbrGzq/cBVZiGtX3jA3kafjB//3LuYi+aCP8QM1mhc3iTNKSBFT75yG8q
 UjGYSujaTlf+dju7Kn4RvrAoHJS8iCzz2gGRlAJDBcuOQ3I4B+kIuNBzaKO3EAn3l+9Q
 xeVmsjpgF+IFSLVuZGbP8/0JufVOdKX3gh3x1pEe4Q8uxEq6TuAvffvGTfRCObv7hm4o
 MlagMfSdQI1BmoO6puB9fNz4bI80LIWOUq6wVQB5g+bUmK/Z5h/zEsQHw6QmVZy2JF3D
 fNk3pJ1/lolgReRjPrz2Hd3Dwr4obgovSI+Qzpg3mTb4czk+jdOyXiwFWYRAKJtO1CAM
 E6Uw==
X-Gm-Message-State: APuU4Z8+eIbbYaqCYDWTaQcEQFPwVdIrzW8MDmIV5SDnAYbkxT3dgQt2
 azWqMNTeDPC1ndueizMEHiuIe7hbPcPNDvQJniXNpG2m+lKIZEh8L//S
X-Gm-Gg: AZFdTZftlq6+fUIG9BS4tQCWtwgn/dYhM+4zJNYB0z7jnLNXlmuyjqmsnwYiw2CVFzY
 844crX/onsBrEt+U+K/P6i3FKa1IXV257di/H0Mbk0Yrqdht/Y82EDpny7XlIt59H13I65PN13x
 uegS9WXLDK1StXENiDbymxAXn/w0Q9P/v+i4huszZbt/Men1A+IX0Ykw/ewD4NEw84xgixMkxEG
 Wgd2Ic0Cl0Ntf+cwz8dDDcA19zITa6ibsuDn7YJAdmCkj25lE/jRT0r1YJIEnf2r3XqGSTEz5bJ
 zVJIoyUWPK40dJVnDjVzAOankR7PrHRVGOc9E5aWKOozjkWA/jrImffn5r8mmYTNYug0TcvDdRu
 0zIIPVNElvW31OiSbndAloJyQx5XGeHVcVHr1LngpHIQmpu3X/Npk3dzjoA8bwDjb3sDRJoJ+nL
 EthOiz4mS8kmkaDfDtB6Fq5YAEd5TI9kWNl/rslbn9TOuPCmnzjWubra+P/YcbY7SZNY1efKdnS
 5QuHdYUlEkPATGfgfZviyT0i0FiB8axoHgesTeVPsAdccbi9GN3UDzVxqPfGKfQLDynxNHHXpVl
 b665WhTi2w+gG9XUaQbsupB5QC/LXJkfEpUgfv2YnTsLx8nPVWbkMfRnNpCsUoq2/s1SDevA6by
 IZ4yFQACCn0ul6lOm
X-Received: by 2002:a17:90b:17cd:b0:3b4:1926:9e9c with SMTP id
 98e67ed59e1d1-3b41c8ff562mr38588994a91.30.1796138211215; 
 Tue, 01 Dec 2026 07:16:51 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b4b0f482bdsm42865699a91.14.2026.12.01.07.16.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:16:50 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 15:16:49 +0000
Subject: [PATCH 2/3] hw/sensor/emc141x: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-sensor-resettable-v1-2-497c3be8ae80@gmail.com>
References: <20261201-sensor-resettable-v1-0-497c3be8ae80@gmail.com>
In-Reply-To: <20261201-sensor-resettable-v1-0-497c3be8ae80@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52d.google.com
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
emc141x_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sensor/emc141x.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/sensor/emc141x.c b/hw/sensor/emc141x.c
index f53ee9f..d183fae 100644
--- a/hw/sensor/emc141x.c
+++ b/hw/sensor/emc141x.c
@@ -238,9 +238,9 @@ static const VMStateDescription vmstate_emc141x = {
     }
 };
 
-static void emc141x_reset(DeviceState *dev)
+static void emc141x_reset_hold(Object *obj, ResetType type)
 {
-    EMC141XState *s = EMC141X(dev);
+    EMC141XState *s = EMC141X(obj);
     int i;
 
     for (i = 0; i < SENSORS_COUNT_MAX; i++) {
@@ -270,8 +270,9 @@ static void emc141x_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     I2CSlaveClass *k = I2C_SLAVE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, emc141x_reset);
+    rc->phases.hold = emc141x_reset_hold;
     k->event = emc141x_event;
     k->recv = emc141x_rx;
     k->send = emc141x_tx;

-- 
2.53.0


