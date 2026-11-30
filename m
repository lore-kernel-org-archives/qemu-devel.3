Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755AD606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R0OMFt5f
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY7ah-0002h5-B9; Mon, 30 Nov 2026 15:03:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7ae-0002eJ-Ny
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:03:08 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7ad-0004w3-2s
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:03:08 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2efddf749e5so43563345ad.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 12:03:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068986; x=1796673786; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1JK18Wqj2hU1re+ehMrlgu49LWQ9/ytRGWf9dKuaBEo=;
 b=R0OMFt5fk2Bg4hPt5zO0TPB88y07JVdXZ6fnQXGPRtrurDtXTeRiLp33J2Zm1IPtWJ
 zQFmBCQjsnODoagncJfHhyGqbSX/4WUTpXCMiJQrS0itWbdlReZsFaRIoTjY6o+ZdTi4
 LUstqAwzEgGDxtpIZYK8BMTgEFlKMuBpsDxGiaKiXEeomGsG3d2LzB8qg3LKsjQvsT6m
 s8FNtDDaHfTxfQaZYAGW2LxNqCAxrErNP+HQ++4N0UqHi7xiGWWRYk0j3RiTb/YlKTUP
 MRd/BVH0TlUtODZMRPJiJumq7/1rpsWEOFk7sfZN/2q+a3bkWGvwrVhNPxTFMWUJDof6
 VWNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068986; x=1796673786;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1JK18Wqj2hU1re+ehMrlgu49LWQ9/ytRGWf9dKuaBEo=;
 b=ns3VifPidiucoD+lSlziz2SD/L84aeIgD/J1O7kDNYVMRePB4LcolbCAn/8MdIg8ZK
 Z3Qc/qdEN8nk46Cn+0oD/TRdWl6EGimYW3lMY1SOeDUZuxQd0T5WkMRDT4dijCrKunjT
 c3er8bPWQmosuixUr2n/nIDGs9SvV9t7QZMiDxldLC8LJZYdD2JTC+rIF9I7YwVOTRHU
 P4bp4PCXqXDlmah8dC47jci2gtQFvyddSDQ2oCa9WG2MulYbvZNGNvMkpgRPpzHyBanC
 ZPUpjYdkyiZch8DBUvawOGzrZHxb+doM99KYAq8VpXcmnvTCRxBRzGRB4VfR0+WkuBHP
 iCxQ==
X-Gm-Message-State: APuU4Z9zsrk92rwcVO2tV09dvcL5od2YAzW6pn50547UAb+tOv/Kh8Qc
 L4jSTQOPtc7vD6ltnCeBwMUynVCVbfdpdMslIQrFEvw+Ghgn2sGPPDkz
X-Gm-Gg: AZFdTZcm1cYAa7UV6XuYzblFzxlmGsSVC0t3R3BLDAaZJhOOQljxH/3BF4rsoONPVTZ
 kuxR6is98jTMNFHZ08T975xZP8z2Zsf/uxyFpdH14R3AJBwRq0LUK/zJ6928JNgTDxo2O7/XQW5
 ewVCvBa+FEZsEcW10QwXQmtIDVcuGsUu7Shl2yd2yUcdtVxfYYHE2dp0WdhOOvNE4UAppFKadpb
 iV5t297kiKQ3o1dk9TWpOiS/WUxd16EKnCQmE5nFSB/iwDTuzv6cdP1AILJQE3/4Wsx2598do7g
 PMMNVzrT/nuD1E21JunkoirZWkSbZ0Fn3075hwGy48xpBTCCX5ZNbtI5jHqiQiSZmPz01QtgN2k
 Nx2+EH2zpgyRPBppK0g7zm/RNiD8Wp9bNGwufjoRABeo+ijFun2pNvbrZjZODwhx8xVXjol31JG
 cs5tPteSncBuREg+redXHXh3fBqQUFPUCwsf51ACvVbCDJvuI7W+x+7loRiAA0vBRqovnHwo2BC
 1Gc5/0Yi78ZCR9l3MsE85hKY9pTh3AUoYEISmau2nxZ6i0peZ7BI9kROOCd6wDyuolc9zmF4Co8
 uTLK6j077taiBO7axLRR3BzGtuAyTzj/ZNTYbEBU/7Z1Jo7joCwHMYWriURub4cBDNA1HI2Br+3
 jx5dYbBslgAU2YvSnofa1rx1zRqcsK7I=
X-Received: by 2002:a17:902:dad0:b0:2ea:1e40:624 with SMTP id
 d9443c01a7336-2f03f1b80f8mr281053285ad.17.1796068985470; 
 Mon, 30 Nov 2026 12:03:05 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f14fc8csm167112605ad.74.2026.11.30.12.03.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:03:04 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 20:02:51 +0000
Subject: [PATCH 09/11] hw/usb/hcd-xhci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-b4-usb-resettable-v1-9-2ee503f50c8a@gmail.com>
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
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

Extract the core reset logic into an xhci_reset() helper for internal
USBCMD_HCRST resets, and replace the transitional
device_class_set_legacy_reset() wrapper with the ResettableClass
interface by implementing the hold phase in xhci_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/usb/hcd-xhci.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/hw/usb/hcd-xhci.c b/hw/usb/hcd-xhci.c
index aac7f67..3d70f42 100644
--- a/hw/usb/hcd-xhci.c
+++ b/hw/usb/hcd-xhci.c
@@ -2716,9 +2716,8 @@ static void xhci_port_reset(XHCIPort *port, bool warm_reset)
     xhci_port_notify(port, PORTSC_PRC);
 }
 
-static void xhci_reset(DeviceState *dev)
+static void xhci_reset(XHCIState *xhci)
 {
-    XHCIState *xhci = XHCI(dev);
     int i;
 
     trace_usb_xhci_reset();
@@ -3005,7 +3004,7 @@ static void xhci_oper_write(void *ptr, hwaddr reg,
         xhci->usbcmd = val & 0xc0f;
         xhci_mfwrap_update(xhci);
         if (val & USBCMD_HCRST) {
-            xhci_reset(DEVICE(xhci));
+            xhci_reset(xhci);
         }
         xhci_intr_update(xhci, 0);
         break;
@@ -3702,13 +3701,19 @@ static const Property xhci_properties[] = {
                      DeviceState *),
 };
 
+static void xhci_reset_hold(Object *obj, ResetType type)
+{
+    xhci_reset(XHCI(obj));
+}
+
 static void xhci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = usb_xhci_realize;
     dc->unrealize = usb_xhci_unrealize;
-    device_class_set_legacy_reset(dc, xhci_reset);
+    rc->phases.hold = xhci_reset_hold;
     device_class_set_props(dc, xhci_properties);
     dc->user_creatable = false;
 }

-- 
2.53.0


