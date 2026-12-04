Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5049E606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ut3rWl61
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLWd-0004kn-1l; Fri, 04 Dec 2026 00:08:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWQ-0004f2-2p
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:50 -0500
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWF-0002F7-0D
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:42 -0500
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8dc85e3adb1so247162b3a.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796360857; x=1796965657; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/7oSdWMoCTG8gGzCcEVHMmmD2bPDM4/XaJjsru1o418=;
 b=ut3rWl61xcn4FwWxKK39ErlD6fRJ5tgXZamnQYcTKs3fU4S+gLf3brOe6EgK/ENuhb
 hBOniYAyWzZ32e5Vj92zmhDbiz30o3I1/7f5vaNmQKGfBLmfODnppoM+Wls2bh7vWUhm
 lf6B0uWBuM+/OGnfiPFDqdeXr0fslwGIn/Xq2SnGoqwdufPhc6mgQmG2pZWqgiHGQ5kR
 WEKH8wGHdCEwrCSm9V9/83LSjJ/AvEfD+8HH3WPP97tpEOgBjovKjuyAYv1KSfKUs7fy
 XPNZWx8LKk3w/aRA1/QVZk9WVyh0i5/Q5gPqlKJk7V5AP1xM2lG7o5KjYojmEEB9+n6c
 S5UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796360857; x=1796965657;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/7oSdWMoCTG8gGzCcEVHMmmD2bPDM4/XaJjsru1o418=;
 b=K5cs6n4GRjOJmC8v/o+nAcyLC+79M4+bNl0mrQ/js2hTYcC7GBoQ2b49pneBFXxMve
 bLgC4IMnF+gVPctX7TbZt1B/ajwelWjqnh1cejLqdP/V5PqDUNHP1u/BOfIHdEI7FPd+
 gaKYouQrypWgx0T+jmH7A0XIznt1YgfEGtCSfCoC9mhQPb8Ikxcr7X1oVhabCfeLBE3M
 mmtLL/di4UIQyyqf7BVKGxbsKJBj8EEUp5KoiijdmPhtAColDAwXLFlPnOx3/n9hqO6O
 0azCBBzuV7jq5QGOOHQ5xe4grr28IX9KCYGgN7ir9oWGgWDvnyWg6QyXGF80oZA8sSbF
 2wNw==
X-Gm-Message-State: APuU4Z9u/JzJz+LfKMjqmU2lvjvB9e9amETzYBL2P7G994nGYxxEmIBz
 knqJpsktBN5IMcfL4LgA97PVTQge91zL0yDXbWDf9w+OfZYxYFt83JuOWGdms5a2IGY=
X-Gm-Gg: AZFdTZdd82CW3TU2Ig1GAsKZ4V4xP5BDNL58iUUgZ3g1tHmaoD31SXU7+8hWzTf0PvV
 OodZgV43RzZgR41YVT07kpJfwnE/Ljkj+11kqY+cYNsh1DQCHI7SsPZMIsMY6eag4N+yYfRAk+/
 o9ioJS+9BlH9/MHutQZAkDUDPUva6xKQUT+gioJnUDgmgbDSr4hd9Z3kiSLR660HFqMamYtEiSn
 Hg6D4knwbsGN/FxQ80LCfYzXhWKqiEGGiJgYeRN6osbyTZ5vhAU+TnwwX27A7grEyF6qPJAWyR8
 0EzuD6N+Re1e1kw7uxhaj5qEhKPXjxU7Gv5S887koZjU95HFEJXKOzezTkkPRLHEbNl1nfEA12k
 SL5RmdDrWMMU8nepxLstgNW+rS+KdInzxVj3jWM3PceAx9UH3Z/LjGt6/i3g8NFUGeB5A2EyVJH
 e8pKh3qg2YZc4T8HjO45oZvFpbFzLr6Rq9QDiPrRtf7S3l2iFrHmxx1x4OYwpWnZGjTj6kpcsl7
 vFt0wfyb4kcUOK9KtdX2+tX+xmaZdGiLYRVmYvOphDY6ziD9hFf6cZ8VqG4n+xwqmSZrja4Bj8w
 alUiDm7eURIITToOsxFzsaxMnCMvRx2dkcpXeXMB2eok8cLsDOGXlMn1TXzW8FwC6hVC0UMcJEo
 NmT9c0ZGZGTdX0CGOpjoRcBqocdkOW8w=
X-Received: by 2002:a17:90b:3886:b0:3ac:b2e6:3181 with SMTP id
 98e67ed59e1d1-3b5e0622a50mr792010a91.37.1796360856767; 
 Thu, 03 Dec 2026 21:07:36 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5dfe8b44asm618263a91.2.2026.12.03.21.07.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:07:36 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:07:32 +0000
Subject: [PATCH 07/13] hw/misc/iotkit-sysctl: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-arm-v1-7-7ceccd0579bc@gmail.com>
References: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
In-Reply-To: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::430;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x430.google.com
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

Convert hw/misc/iotkit-sysctl.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/iotkit-sysctl.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/iotkit-sysctl.c b/hw/misc/iotkit-sysctl.c
index 90dde4d4dc..041687d130 100644
--- a/hw/misc/iotkit-sysctl.c
+++ b/hw/misc/iotkit-sysctl.c
@@ -786,9 +786,9 @@ static const MemoryRegionOps iotkit_sysctl_ops = {
     .valid.max_access_size = 4,
 };
 
-static void iotkit_sysctl_reset(DeviceState *dev)
+static void iotkit_sysctl_hold_reset(Object *obj, ResetType type)
 {
-    IoTKitSysCtl *s = IOTKIT_SYSCTL(dev);
+    IoTKitSysCtl *s = IOTKIT_SYSCTL(obj);
 
     trace_iotkit_sysctl_reset();
     s->secure_debug = 0;
@@ -919,9 +919,10 @@ static const Property iotkit_sysctl_props[] = {
 static void iotkit_sysctl_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &iotkit_sysctl_vmstate;
-    device_class_set_legacy_reset(dc, iotkit_sysctl_reset);
+    rc->phases.hold = iotkit_sysctl_hold_reset;
     device_class_set_props(dc, iotkit_sysctl_props);
     dc->realize = iotkit_sysctl_realize;
 }

-- 
2.53.0


