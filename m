Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A498C606A31F
	for <qemu-devel@archiver.kernel.org>; Sun,  6 Dec 2026 21:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nJME2hk1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaJTZ-0007LC-Dr; Sun, 06 Dec 2026 16:08:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xaJTX-0007L2-W5
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 16:08:52 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xaJTW-0006q9-6O
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 16:08:51 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f11330e550so15939455ad.0
 for <qemu-devel@nongnu.org>; Sun, 06 Dec 2026 13:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796591328; x=1797196128; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=zkZDVpivsTSQ1LC7oEkwfkPZcZq+1LIZLMJIgVG3WyA=;
 b=nJME2hk10i7znSXCMn+OpRta01j1E/uCBQrI1i0hhncsjvrh4j1bAslvbGHkDRHvec
 wEf2dE7tcExPMwC0hyS+igLAxz6cNF4ziYFCQmpBpWm+rg3jaMTrEpITi1wmtxbVaNDL
 7OU8TcaEfXEQIwAP1jxP68SNAHrO1SpTtfVk/8gjz48vr4adLc5eF0Ik70PS+Hj+TMq2
 7uHjRdCUCSw9GNHZ3Cz/6XV8iU8MASk1oKYNjs3pgsS843RO+IEuRXwIu3MR9rxDVwSB
 O4ybV25idVOF3Ymv4grcZ3KeRmvJ+7/2g4nBudT89+o6kLDnBDRS0v5590BVMyRbfGZc
 jSaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796591328; x=1797196128;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=zkZDVpivsTSQ1LC7oEkwfkPZcZq+1LIZLMJIgVG3WyA=;
 b=iqNOoSC/rlUp2XzT781NscLvdPFlxsVcj42YDfbjoeVLplxybMYmx8cbd+BT4yL1TR
 UWmBYr1CDSZbjNjUYimMpm+UO+JW32KUFgNSKIkGLiFKUA2g6pr4ParJ9oTEF5tONBud
 CtMiPc5zI/aEvxlkDt47jlX22BaPcgwF8Bv6IZHr6jO+crb7Bshu4Qos1oAuDRz/Yix1
 65cf4YP5eLDQpeRYyA8FSxzHJfDwQ8fZaybQerUVdSSuGlcSMOmWlRZqgshBjhfFPyIJ
 o7oaHATpk2zjPUDIP5CXF6ZHeImq//xIgOwORc2A3O8fK7i0BT7KM/YE5US1wvvhBdDb
 Du5A==
X-Gm-Message-State: AB4q+uHOwre1tdrCkrG3QJEHDwXcADRFW3cRKUFN0kA+bN77X77jsL85
 MVWPVfHaWAfYEmBCIunofpTc7DV4/8ZR9s5HQM3HOdSiAGMasIZGLZzK
X-Gm-Gg: AZFdTZd2hxBppfefW9vFbitndlxhkhUBaeJ6kOevCfyIbUes3cNkHSvx9Ekv46ePoOB
 wIveJw8jSGeWEJ1X3MKqhjXQJS/smc90Ou9ao6DJrBI7usXRqxrjmCOz3h6tS+KL8lSChf+ePdG
 xTiJalWlpbXZNef47Vqx0h2X8dcjOaFysD4cBN3ypC6UrCcoEagFsFcPPLMICOWNP5ZbRDUDlYR
 5b11klkOg6PVCge+gG+WS0rWy6IOSBP0P5gImtFtm/6+Uj+5DFccBx0Q0DJXDox8GGYH/Edno6n
 CFvJgB00FZjIqZz6KNue59jONR9YP4D+iV/ZSGBtUk8CUA0pSSElCtaQXCw+rzAp34lQpZ30wg2
 OvS/yK+JqeOB1EnCmvewIC0FapT55PEpIxDoRSRsIT53be92wZyAbleJrugDhw+PDnQIh1Z/E5L
 XauOhCKRkvxRLuDvOelukrcIcTipP/tNrwuCxAhe+I2MyRhsglp3vSzfbJvuL8mSPrh/7XiwFgb
 QN7VeZheaNnDw6g1tCSkfp64IYBxCk5qwTJdCURAMfRqRqipOSfB9GOuDFpWa2lX9iGYuMLoVDB
 l3n/EKJDdUuVDMscELNT1XmWhIe841I9KA/wdGlCpAnICyq4DDy1P1jrTRFNSaR1hFjJetc9gAS
 zixwQoeM9fG/AdZdfRwc0zHlLqrEdX8yI
X-Received: by 2002:a17:903:4b43:b0:2e9:8bd4:577d with SMTP id
 d9443c01a7336-2f1ba196753mr85166535ad.37.1796591328196; 
 Sun, 06 Dec 2026 13:08:48 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b7961aa5sm37470835ad.61.2026.12.06.13.08.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 13:08:46 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Sun, 06 Dec 2026 21:08:41 +0000
Subject: [PATCH v2] net/colo-compare: Convert object properties to class
 properties
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261206-colo-compare-class-props-v2-1-5da27d9153bf@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NTQ6CMBCFr0Jm7Rj6E1FX3MOwKGWAGqBNB4mGc
 HcLXsDNS77ke++twBQdMdyzFSItjp2fEshTBrY3U0fomsQgc3kRMtdo/eBTjMFEQjsYZgzRB0Z
 Vt0YVzc0q2UCqh0itex/Tj+rH/KqfZOd9bzd6x7OPn+N7Ebv3x80iUCBpq7XJC6vEtexG44Zzc
 qHatu0L1iIgn9IAAAA=
X-Change-ID: 20261204-colo-compare-class-props-3bfa37d9c32d
To: qemu-devel@nongnu.org
Cc: Zhang Chen <zhangckid@gmail.com>, Li Zhijian <lizhijian@fujitsu.com>, 
 Jason Wang <jasowangio@gmail.com>, 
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Instance-level property registration via object_property_add*() is
deprecated in favor of class-level registration in class_init (see
include/qom/object.h).

Move all property registrations from colo_compare_init() to
colo_compare_class_init(), replacing the iothread link pointer with
offsetof(CompareState, iothread). Drop the now-redundant
colo_compare_init() callback as QOM zero-initializes instance state
(leaving vnet_hdr false by default).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Changes in v2:
- Drop redundant colo_compare_init() since QOM zero-initializes vnet_hdr (Zhang Chen)
- Link to v1: https://lore.kernel.org/qemu-devel/20261204-colo-compare-class-props-v1-1-e4c44a07c318@gmail.com

To: qemu-devel@nongnu.org
Cc: Zhang Chen <zhangckid@gmail.com>
Cc: Li Zhijian <lizhijian@fujitsu.com>
Cc: Jason Wang <jasowangio@gmail.com>
---
 net/colo-compare.c | 66 ++++++++++++++++++++++++++----------------------------
 1 file changed, 32 insertions(+), 34 deletions(-)

diff --git a/net/colo-compare.c b/net/colo-compare.c
index 9b04b28484..8d3e297c1e 100644
--- a/net/colo-compare.c
+++ b/net/colo-compare.c
@@ -1354,41 +1354,40 @@ static void colo_compare_class_init(ObjectClass *oc, const void *data)
     UserCreatableClass *ucc = USER_CREATABLE_CLASS(oc);
 
     ucc->complete = colo_compare_complete;
-}
-
-static void colo_compare_init(Object *obj)
-{
-    CompareState *s = COLO_COMPARE(obj);
 
-    object_property_add_str(obj, "primary_in",
-                            compare_get_pri_indev, compare_set_pri_indev);
-    object_property_add_str(obj, "secondary_in",
-                            compare_get_sec_indev, compare_set_sec_indev);
-    object_property_add_str(obj, "outdev",
-                            compare_get_outdev, compare_set_outdev);
-    object_property_add_link(obj, "iothread", TYPE_IOTHREAD,
-                            (Object **)&s->iothread,
-                            object_property_allow_set_link,
-                            OBJ_PROP_LINK_STRONG);
+    object_class_property_add_str(oc, "primary_in",
+                                  compare_get_pri_indev, compare_set_pri_indev);
+    object_class_property_add_str(oc, "secondary_in",
+                                  compare_get_sec_indev, compare_set_sec_indev);
+    object_class_property_add_str(oc, "outdev",
+                                  compare_get_outdev, compare_set_outdev);
+    object_class_property_add_link(oc, "iothread", TYPE_IOTHREAD,
+                                   offsetof(CompareState, iothread),
+                                   object_property_allow_set_link,
+                                   OBJ_PROP_LINK_STRONG);
     /* This parameter just for Xen COLO */
-    object_property_add_str(obj, "notify_dev",
-                            compare_get_notify_dev, compare_set_notify_dev);
-
-    object_property_add(obj, "compare_timeout", "uint64", &uint64_type_info,
-                        compare_get_timeout,
-                        compare_set_timeout, NULL, NULL);
-
-    object_property_add(obj, "expired_scan_cycle", "uint32", &uint32_type_info,
-                        compare_get_expired_scan_cycle,
-                        compare_set_expired_scan_cycle, NULL, NULL);
-
-    object_property_add(obj, "max_queue_size", "uint32", &uint32_type_info,
-                        get_max_queue_size,
-                        set_max_queue_size, NULL, NULL);
-
-    s->vnet_hdr = false;
-    object_property_add_bool(obj, "vnet_hdr_support", compare_get_vnet_hdr,
-                             compare_set_vnet_hdr);
+    object_class_property_add_str(oc, "notify_dev",
+                                  compare_get_notify_dev,
+                                  compare_set_notify_dev);
+
+    object_class_property_add(oc, "compare_timeout", "uint64",
+                              &uint64_type_info,
+                              compare_get_timeout,
+                              compare_set_timeout, NULL, NULL);
+
+    object_class_property_add(oc, "expired_scan_cycle", "uint32",
+                              &uint32_type_info,
+                              compare_get_expired_scan_cycle,
+                              compare_set_expired_scan_cycle, NULL, NULL);
+
+    object_class_property_add(oc, "max_queue_size", "uint32",
+                              &uint32_type_info,
+                              get_max_queue_size,
+                              set_max_queue_size, NULL, NULL);
+
+    object_class_property_add_bool(oc, "vnet_hdr_support",
+                                   compare_get_vnet_hdr,
+                                   compare_set_vnet_hdr);
 }
 
 void colo_compare_cleanup(void)
@@ -1468,7 +1467,6 @@ static const TypeInfo colo_compare_info = {
     .name = TYPE_COLO_COMPARE,
     .parent = TYPE_OBJECT,
     .instance_size = sizeof(CompareState),
-    .instance_init = colo_compare_init,
     .instance_finalize = colo_compare_finalize,
     .class_size = sizeof(CompareClass),
     .class_init = colo_compare_class_init,

---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261204-colo-compare-class-props-3bfa37d9c32d

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


