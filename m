Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCFD606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 03:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0NYF1O/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXrqP-0005iI-7v; Sun, 29 Nov 2026 22:14:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXrqN-0005he-A5
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:14:19 -0500
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXrqL-0005j6-Fp
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:14:19 -0500
Received: by mail-pg1-x530.google.com with SMTP id
 41be03b00d2f7-cd61cef87f1so4537435a12.0
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 19:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796008456; x=1796613256; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jlUYf606XHMNiYB1yKefPjwSVnWGIOhjQqNk9azQ4qs=;
 b=N0NYF1O/IL5saCDE2pala69hRIO2/4gdDJNG/lBOYY6Zpkash4RcNnV5VTxH+fveh3
 MN/g+JiV2O4ULi2gtcpmpFhYQ86PsRlapamJ8+GHKfjl8iAe8kNRSKJrxqJZQtK0GOsp
 4Xsvwx3vDuyvvbxwKzuSzQv9639elYnhySfa5pTsThiTPg4THdiN/2ihJRF5ytI4ig/6
 pqmx8meB8r/ilZyglKnaaSaRsvSIbTuDvoDznuJPxssaVHaJFcNe1cE3Ci51Xe5arm9A
 J+WXoY/7BhXbahX/6fL+o/ZJr3+C05sq0qcPKEWjnbNPglBrp7Y9bfInmipwFNMl2jPR
 bi4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796008456; x=1796613256;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jlUYf606XHMNiYB1yKefPjwSVnWGIOhjQqNk9azQ4qs=;
 b=UYdu7+HJtWSZxdyRwjoxzOpiqeri6IFVE2/+G/l9bWxaXDnyNoNlf+9cJOl15rmVOl
 EI4LRk+FbJpHwBjrqUDt5wLnf/8m4TFHhyH25aXCCidiuLiQ+0vslUQJK7kOhEibNI2c
 dcuxBAh1Rp8k1yQJl9GWfWAulRsj4HCGFe5dDKGlG4usM84dnAMJ6jOFKW4ddXKBRSgm
 qfnxxmsEOIjGd88aLfGStm3FY5esTo+3FC3BUbWhjebagD3Er/KglDw3zl2V1XC2to+2
 HMJSOCoyurGyFwBLJmCWvJc+yUMTNMPb2Sv8JHyQThRN2JrFQ89R4rrRpqmcgLK1aSfg
 mYBw==
X-Gm-Message-State: APuU4Z/yxOgQJyw/EEBRpjJYgCebrZc7OrxN11O5jFU1352/UNHSPZui
 x4lErMedHSN2Mh9ndLMq3YIk4ce5cC7Sm09W3s5uI1/y0Iuz9wazJucTF1QUd3dt
X-Gm-Gg: AZFdTZeh2RhnxkPuYGglTcKK9xhr8CJ6EvhFXMY0PMmURAiwnnrkwLcx9/MwMhS9wUa
 HAPIV6N2MtOM/Rl0w89JOZHDD5KFIM0MeqPMDD3E2sQBflfoCeQe77SGHWMGskh/QoIxnyn/zhB
 Vv1CYKTPa2cF1RXa11jto6F8hQXVMraH6NfBuXQWjUcoA/7FmV6FFrn/2Ct5byHegdUQXtckPCW
 p0ZRCpVOqgpCnzjxXmoWQPdQ0GcMREgGIj6Rm8tVPoNe2+aLxpYUmwVzKAKgQzkCb3Km+z0N0sY
 +nlPEH5LcOOZ00x8Q5fF8Pojhrppt2Ma7aIYh5OQ/SW43rB8Zv2ncXlfb3XoGnGnyV5NmFzjCr/
 XcTH5tQ4dnUwDuACdexKxmRf+P0jjoI+Uj4b+MlPz+M8jzDIuntbkpdHlw8saJs+cJYQV+04BVQ
 iQQ3eG04sSSdsBdCtmM7HvpFdKJEC9K/vYOo0ghrPMzFwkANJFO2drPGAAymzky+y6fAFj4XVMV
 urIURiCXDSzgit76mG/EdXb0Lrp1ZCe2VNzkPMoc4x88kwn2jf8Lzk3VV2tHblg8jtMp6s+GmGv
 bou0PsaaFe9DK1f+WozFKNwV3uTHe6vH69jDQLVTM31ETnWB5rpJWC/eOz7Q3ESpBNDSYSmudqa
 zTigeFaya4hUyL+p/VS3OENYf/slZ1F5Pqs2ONwuKAHvk9IMLSSsS
X-Received: by 2002:a17:90b:4d0a:b0:3ac:ea3b:f28b with SMTP id
 98e67ed59e1d1-3b41c9cd21fmr28014907a91.24.1796008455874; 
 Sun, 29 Nov 2026 19:14:15 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b40578d771sm51761615a91.1.2026.11.29.19.14.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 19:14:15 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 03:14:10 +0000
Subject: [PATCH 1/4] hw/s390x/sclpquiesce: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-s390x-resettable-v1-1-84ae89a7bc53@gmail.com>
References: <20261130-s390x-resettable-v1-0-84ae89a7bc53@gmail.com>
In-Reply-To: <20261130-s390x-resettable-v1-0-84ae89a7bc53@gmail.com>
To: qemu-devel@nongnu.org
Cc: Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Jason Herne <jjherne@linux.ibm.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Ilya Leoshkevich <iii@linux.ibm.com>, David Hildenbrand <david@kernel.org>, 
 Cornelia Huck <cohuck@redhat.com>, qemu-s390x@nongnu.org, 
 Farhan Ali <alifm@linux.ibm.com>, Jared Rossi <jrossi@linux.ibm.com>, 
 Zhuoying Cai <zycai@linux.ibm.com>, Joshua Daley <jdaley@linux.ibm.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::530;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x530.google.com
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
three-phase ResettableClass interface by setting phases.hold directly,
as TYPE_SCLP_EVENT does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/s390x/sclpquiesce.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/s390x/sclpquiesce.c b/hw/s390x/sclpquiesce.c
index da4c8f3..cc8173f 100644
--- a/hw/s390x/sclpquiesce.c
+++ b/hw/s390x/sclpquiesce.c
@@ -13,6 +13,7 @@
  */
 
 #include "qemu/osdep.h"
+#include "hw/core/resettable.h"
 #include "hw/s390x/sclp.h"
 #include "migration/vmstate.h"
 #include "qemu/module.h"
@@ -105,9 +106,9 @@ static int quiesce_init(SCLPEvent *event)
     return 0;
 }
 
-static void quiesce_reset(DeviceState *dev)
+static void quiesce_reset_hold(Object *obj, ResetType type)
 {
-   SCLPEvent *event = SCLP_EVENT(dev);
+   SCLPEvent *event = SCLP_EVENT(obj);
 
    event->event_pending = false;
 }
@@ -116,8 +117,9 @@ static void quiesce_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     SCLPEventClass *k = SCLP_EVENT_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, quiesce_reset);
+    rc->phases.hold = quiesce_reset_hold;
     dc->vmsd = &vmstate_sclpquiesce;
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);
     /*

-- 
2.53.0


