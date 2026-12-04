Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 935FD606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rSJ2qLNJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLid-0007Bz-6H; Fri, 04 Dec 2026 00:20:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLiD-0006rh-5Y
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:20:01 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLi8-0006ph-Cz
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:20:00 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f048476ab9so5013355ad.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:19:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361580; x=1796966380; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gD1F5ij7qsMljjMLEZ9emKx/kmTYhlDMaBQ3oENYkH8=;
 b=rSJ2qLNJ7FAK0n7ZA/YsYG8islE2LglGDZ8BFh//RhfHS2HIkBULHvh901dShbWAE0
 A473O8ZvTqmcaxjEtzfIeAOTp3Zw2AHUjv0bo0orkAKj38L8Mca1tnlbnfqHT0yVPwJW
 wV1rsGguGacWMkmEU5tHYXHvhMteHJU5AZX1JwmIW3rX/7dXiEhSD0PNnSYxFc5sOPpb
 awObKLgMAflvcVpx/HCrW8cZ+NMsMYzrMimeGUssTgzop5qhaUic19YMTayScPHRZL4s
 LxcU7rjqEVyhp//E//SJnMG2y5WUYtfHeH7697d097ClfA3Sgi7wH8/YY41WQnkkF9Bs
 LqKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361580; x=1796966380;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gD1F5ij7qsMljjMLEZ9emKx/kmTYhlDMaBQ3oENYkH8=;
 b=x6c7NVhijBljIJnarKPcR2pY6fgYJRMjyldtJv8WBqjb1yF5Rt33crAunKvrOlYZ6Z
 E6lX4Sm8Jh73uWbMLnNLoWML3zX43O5Fof0b0quSDm/hrTQGB28CHkRdjAAYYumAtEqZ
 FOvvNn2RuF1yOmRJ5tbPHkjo4/3uj1vGddHSh4VZGMMsACjeAh6D4Yo4pomNy6a5Ho4a
 yM5khFZUIpQfWsuAJamgPybHtdAOA1/qQBEtxJ+nZExw8BtsMWjxeNvaJAEMUVVz31rS
 ccQCi44+go6gbGSNGEhc5RMPuhH9vsOtFtWrz99Vw/QduAAzb4LG8LblmPpX0h8qB19k
 B4cQ==
X-Gm-Message-State: APuU4Z/iEzxK9EuWwy50ntR3fIPzbypcUiCNZrm6SG7z2921RHLexafe
 BTpLbhQpxZeDNKaPfYz3prA3voH4xyN8V6OM30o3259iUMQFjEdtN1G0
X-Gm-Gg: AZFdTZf32mN7x2JxDODFLjmoOoW81vBpHVE3nrhUIHMggUl/WjUIPnOXflwEeNlRofM
 ij3LQmeszmuWwgxPdCIK+lUPHRxc6YyVq/xGtb9q+6AfNZBG7bK5IS5zx6fyzL3zMQ4mnY5O7Q9
 DyU9LNVv96jZwR3d7sulNTP+kK0kO7U0s8H+8y8wc1kZ9pFpKaRcgKy+oWvxP+P12b9Ie5YpwM7
 FfIKeXXKn6sAtPeTQ/vvetrIPLosDqs7zlfehReK/m72un3Df4XoygRWm+zojh1v9zr7UpHAtG1
 n0Uc9TDG9nbbKdAFBmluuH3SyonerU3CZO1Y9jExVf/8x4E1BZ7Na3Qk5d/aLX0uB5eUeq/b9VP
 FaaIrwlutg4FJQQWlFaYSnvp9Jl9isP++rrRyvEKzAkaYuWt7Kebl4ElqhB6w1ooS65lwASrt9i
 vd20lIsmBUtdm54Q4re7Yeyzx0A7D+/vxjFXlgRn3LF0Llb+5ALSw4fqHJORbPqM9jesUSuYIyW
 3ALBXtvOIMGFMVICkYSHmUVS7vp6bmw6Qzj+hbd8DiShiIZO3be3zfx1XQnCzHypw8LgdlXbs4o
 fgzO3B3yia8p3fU9x/i4PGo+tv71Sr4G8do6LKI+Kmcuv7/n8pzME116be1zV2rPdiQiiEDixi8
 2XVs4oW9gNa6hj8tdta3SVogfD+2A1t2ZdsB7VmitoLAlyZ6WovhM
X-Received: by 2002:a17:903:1ae6:b0:2f0:6cc3:74e9 with SMTP id
 d9443c01a7336-2f1ba2455aemr8373085ad.57.1796361580530; 
 Thu, 03 Dec 2026 21:19:40 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b784e04esm4816015ad.9.2026.12.03.21.19.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:19:40 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:19:37 +0000
Subject: [PATCH 4/8] hw/misc/allwinner-h3-sysctrl: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-allwinner-v1-4-1810f5380311@gmail.com>
References: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
In-Reply-To: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 Niek Linnenbank <nieklinnenbank@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62a.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/allwinner-h3-sysctrl.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/allwinner-h3-sysctrl.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/allwinner-h3-sysctrl.c b/hw/misc/allwinner-h3-sysctrl.c
index d37c0a6e26..c49f4eb016 100644
--- a/hw/misc/allwinner-h3-sysctrl.c
+++ b/hw/misc/allwinner-h3-sysctrl.c
@@ -86,9 +86,9 @@ static const MemoryRegionOps allwinner_h3_sysctrl_ops = {
     .impl.min_access_size = 4,
 };
 
-static void allwinner_h3_sysctrl_reset(DeviceState *dev)
+static void allwinner_h3_sysctrl_hold_reset(Object *obj, ResetType type)
 {
-    AwH3SysCtrlState *s = AW_H3_SYSCTRL(dev);
+    AwH3SysCtrlState *s = AW_H3_SYSCTRL(obj);
 
     /* Set default values for registers */
     s->regs[REG_INDEX(REG_VER)] = REG_VER_RST;
@@ -120,8 +120,9 @@ static void allwinner_h3_sysctrl_class_init(ObjectClass *klass,
                                             const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, allwinner_h3_sysctrl_reset);
+    rc->phases.hold = allwinner_h3_sysctrl_hold_reset;
     dc->vmsd = &allwinner_h3_sysctrl_vmstate;
 }
 

-- 
2.53.0


