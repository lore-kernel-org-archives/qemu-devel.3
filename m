Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1A6606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1Wvcup3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYSjq-0002h3-EI; Tue, 01 Dec 2026 13:38:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSjd-0002ch-Vx
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:37:51 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSjZ-0007L7-Un
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:37:49 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f0458cc9easo94417785ad.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796150264; x=1796755064; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dgt/AlaUtgGN0NJbfz7MXQ6m+dtkXq9MJrK4nJ9X4/Q=;
 b=P1Wvcup3jSHdwj8fPC1mTrVT+imjjHmAuNs3jKEpVzSNyvEohqaOmL6At6JAtdEr+C
 SNtoaCOKVTZc23XCD0vcGceDLI8I2sm06JourIPCGsKyFd/9rxzbGBDNLw5uzlhVnwQP
 f8lc1X8Xpb93DTPPv3BHLjbdfk8oC/y/oLrjCM90D695OvwQ2exmnyUvFDaixSQtAToQ
 FwZK7BmDxNkCVI2N8NJvvwI7qStg1CLU8ADV4bk8bpI13pVN5QV3O5RTnYzqVhv1Wh6d
 2dVED0Ysosbi893UqN9zVZO1GZeJWu1GLMHMwvWJWelxuYohSEHZzfbDcieewiov3okw
 m0Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796150264; x=1796755064;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dgt/AlaUtgGN0NJbfz7MXQ6m+dtkXq9MJrK4nJ9X4/Q=;
 b=Da3wTe0cqoTcds89gT9w6rByMJcqM+d3e9Ir4RjZbO2W+M1SZ2ntutOCZjzF5Jxmbb
 SbLRZpheFwCM035N2mEUYRdhPGJ9XdLzXad/AKiDi5Ag3213sFgBJsoN2uJI4zzMy/ti
 WoIS6qxycdN/yB292zQCeAXihiSDUiT6YN996gDZ3QKRGXlUlTPQHQnHCAA5UOdQRVqu
 fC75ElMoEQ9pGhnldoRxASdtkD5bIDIo6NeafUnZtcBUJBmDJjKmf4MjgHhj08vUchyt
 vpBQiC5ZLPl2n9skK/Zx4hn8UNMuSyQT022NnYzTHsmKiOrRGSBwphw1M7clnh7RQ1YL
 ZmiQ==
X-Gm-Message-State: APuU4Z+1eUf3jSD1nlPQY0A6roCoJ9gY+wTfSq5H4ISqabSkqTGBzZG4
 i5TF0juoXsVOesizhEUGjNMGOqkX8u2AnQpIAX8BYQE9xwDFxvNjcs7p
X-Gm-Gg: AZFdTZfKAI790eXG6Yj+y8A4DMbNa7jo7nsHwCw+vJTpNIF7BiK5nS7w8YDLjMShtw4
 IwBSzqKVnhM2b+580X9ouYE3ORoU8JR+1ndTUIM3vzUJLrtqA7srAfTW4TiPTmhAGe9x/gso2Vn
 C1hH+/v/B4CJcEF1e8kF4G1c4YA+LnmxsdAKoa4GnywHjiHvOou6J+EAxZbPw/FOVRJ1gmPsUYy
 JjES5R/X72zMUCXiRhIG0qv8CwOSH3Ja4QjXxG7cfHwS7MlzfDSNw6wl/n5jF8HzhYS1h5bLMD5
 8NnG5/mxdy5/ERGyO9DByM8SPGsA8b+lkvftW9DjBJXjjmsSq2JBitzlSLy58gvlfXrK1KRJg/G
 O6p0RqZpOuedDxH+AqX1SX3g57/EwGxqXyhcSBzPJqhjzbhDvVQPnt9j1uTo+UUYwS9tEDOVKif
 7U6YVt6aL8vahfCczNE6OjEFBwf5XLexo1w4Z9TYi05D2yMFmrVZmCMlWlvSmOwBvTyRzUeApki
 vvpeGmvpvcjlOBikg1r1NIXldpsSpTG371kmgK//v+N6wWPSOkTOQfyHlPuCmQ87sM9SVL9qR/k
 RGOlDVMJeRk2Ry5BO+Jq8rHQg+Ie+boEB4ipteTuXRCRAirJtjb9mkOp+QebSSnQsTu8ICq5rc2
 TOXaM21p7+CMQ6nbXLEwQ7ms3qQPP5o0=
X-Received: by 2002:a17:903:b0e:b0:2eb:1bba:abbd with SMTP id
 d9443c01a7336-2f03f2069c2mr363042305ad.60.1796150263740; 
 Tue, 01 Dec 2026 10:37:43 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f17040cc30sm7805165ad.16.2026.12.01.10.37.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:37:43 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:37:42 +0000
Subject: [PATCH 4/4] hw/i386/kvm/xen_overlay: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-i386-kvm-resettable-v1-4-533d6089e8e9@gmail.com>
References: <20261201-i386-kvm-resettable-v1-0-533d6089e8e9@gmail.com>
In-Reply-To: <20261201-i386-kvm-resettable-v1-0-533d6089e8e9@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 David Woodhouse <dwmw2@infradead.org>, Paul Durrant <paul@xen.org>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x633.google.com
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
xen_overlay_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i386/kvm/xen_overlay.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/hw/i386/kvm/xen_overlay.c b/hw/i386/kvm/xen_overlay.c
index 74cadff..423da73 100644
--- a/hw/i386/kvm/xen_overlay.c
+++ b/hw/i386/kvm/xen_overlay.c
@@ -146,7 +146,7 @@ static const VMStateDescription xen_overlay_vmstate = {
     }
 };
 
-static void xen_overlay_reset(DeviceState *dev)
+static void xen_overlay_reset_hold(Object *obj, ResetType type)
 {
     kvm_xen_soft_reset();
 }
@@ -154,8 +154,9 @@ static void xen_overlay_reset(DeviceState *dev)
 static void xen_overlay_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, xen_overlay_reset);
+    rc->phases.hold = xen_overlay_reset_hold;
     dc->realize = xen_overlay_realize;
     dc->vmsd = &xen_overlay_vmstate;
 }

-- 
2.53.0


