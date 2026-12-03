Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FC8606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vQVKTWah
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4md-00064W-3F; Thu, 03 Dec 2026 06:15:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4k2-0004p8-Dt
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:46 -0500
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jx-0002M7-6R
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:46 -0500
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so13506723f8f.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296360; x=1796901160; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hnHWaIfv5q/M2A5HNBzZTOwgxW96TGX4/fwEWpndVMs=;
 b=vQVKTWahyw8ZU3gTitlEo7FmTitAcQbokUVVOaMGXYU/Ksj4Cw2UmhrMwfg1jxnEQN
 JvL8dN7MI5kfmOSGT+f+LkQTemwSGzprVQ3oRUdxqmf8qLh/4E/H60g1dBx2w6JDKRn5
 ZTJ09G003gjN6rDLrtz68d54CitpzpODzd3RSmJcOFHgQvKguTAMOv3eab1hGVNN0OyY
 HtZiWoySSfkGpCa1t/Va/orq/Xw+EKVM3lFAOmC4ogA8afaeUbraC0gbCWs9+d72xUwo
 i/skFX2ZoD0147WHtIez/KxsSUmQEYDW+3FcR/eummoP8Ah6N++iK6VZ/mXHxb/TNzD6
 OU3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296360; x=1796901160;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hnHWaIfv5q/M2A5HNBzZTOwgxW96TGX4/fwEWpndVMs=;
 b=xQKTf05o7zDtGd3N1gtgELaJbK2OLVBVQl+eCA42YU79mIbGbHcXtOuyXW9lW+LkgF
 ugZBz2t9/rq01ysf00gLSv5rjDG68rgbbFSKBabLx0rPo2+i+Y7qDSMvryWolrFleEF9
 FlN8q8zmvgMR8jIBQ26DvyRwNyJ6NW6Fi6VxI/FDgPTWORtSQRCQkjUEiwQkPwXp4dBI
 4r2gP/YlX5yN1q8j5SEWYszgFKw0BIWMy1isXfjY4HdizgJ9SV3/hV+mntzRn/h7WfHG
 IFPtVT3GLqc30LQtpmYlEgPUohM5Z5+GNZspbwjC3FldufJEFWsRQwb30UnZbYti4NYe
 N/Ng==
X-Forwarded-Encrypted: i=1;
 AL+hErE3bsa3cc60hQ/5M5c/BZAbtQg3wvQxqs+YNYAghLogKYQ3rol06Faug/IF4ZIbc4OUdpRIhIt0ypp6@nongnu.org
X-Gm-Message-State: APuU4Z8jrb9CMS6rwqnUE5PkSEyv0ifD3GCnVHeDIXTb4AsjYxilwPOe
 9TUe/ctOsysJKIfgVaiFr9VWERD8Mw/Ft9hmpovaRpkWPJL/HUXMm6a4OqeDrZIoquc=
X-Gm-Gg: AZFdTZd8MSWVb7fHCl8sSD22H0RIYWexFdHVg//b9Ls9I/sLk1hJv5GSauOhWWIj3WZ
 dvdQRomebBSasA+sCS/eCFWP2zh6w/XPMbQobCLuzgdf4ABWYutaCC8dlt+HOlKrSdsNKf0YrYh
 S2J3KQBKa/pwbfKRJzt3hKNVHgtTfjdBWvGc6bOxEDLDDZApSx09mfAvlVlKdzBLUYNM90OFB/u
 RZeGmxX9QyfqB0L8SKickIxa22yyzUPA/N4V5qSBJWR/Amh5ZBxxIg9zp5vCxgxtDQqmYKDTxfA
 wazXLxkRE4ayJ29YGYosLtbxkWmfLb1JZoWb1YQMDelfOCZth03bUTl8e1bYmwc6tSdSB4TExmm
 QTCcVMALYtw5FITk/V3bA13uU2T4jkL3e3+oMBHdGVjiK4GWNlV9/2oT03fyyXtWv5bTeus8Uoi
 Q5Yku24okAFDQklxyWXZ2j5zUZxmegopnRiiEtv6WZNCaNHzmz1rGPnlzpNr8hfPqdjYkwXAvAe
 z2IXyrTThqat1LAZx/Ref+qVdyB6Gwf/0wCGu1a94byFxDYq3qb6MaPssKO+JH8vIUnJQfKhJyH
 XtJ2WC93cSopFH4/51quosKqgRoDb8Q+bhVzDQtHcKg/SIO5FQXQBGDeu8tywggMVvQLV0GTgmk
 dp3jkSLhP1Vy6v/pOFuoagExYwZle6N+uUA==
X-Received: by 2002:a05:6000:1889:b0:48d:ee35:b3fe with SMTP id
 ffacd0b85a97d-4abab5ea3b3mr101738332f8f.8.1796296359686; 
 Thu, 03 Dec 2026 03:12:39 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:38 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 77/77] hw/arm/virt: allow virtualization=on with gicv5
Date: Thu,  3 Dec 2026 11:11:18 +0000
Message-ID: <20261203111118.1380524-78-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that the GICv5 implementation supports virtualization, we can
remove the check in the virt board that prevented you from
using 'virtualization=on' with 'gic-version=x-5'.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/arm/virt.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0b11f7e328c..3c99a8e0641 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -3032,9 +3032,8 @@ static void machvirt_init(MachineState *machine)
         exit(1);
     }
 
-    if ((vms->virt || vms->secure) &&
-        vms->gic_version == VIRT_GIC_VERSION_5) {
-        error_report("mach-virt: GICv5 currently supports EL1 only");
+    if (vms->secure && vms->gic_version == VIRT_GIC_VERSION_5) {
+        error_report("mach-virt: GICv5 currently supports EL1 and EL2 only");
         exit(1);
     }
 
-- 
2.43.0


