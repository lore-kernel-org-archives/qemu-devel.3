Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA3D606A682
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNM1n1kD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZR1z-0002Gz-UQ; Fri, 04 Dec 2026 06:00:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZR1y-0002Gl-5g
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:00:46 -0500
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZR1v-0004uc-TT
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:00:45 -0500
Received: by mail-pg1-x536.google.com with SMTP id
 41be03b00d2f7-cdb2e0062bbso357670a12.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 03:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796382042; x=1796986842; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=GL3Prvmmy2+uTiQUdTg7WCria/ouDB7sTwRrChnUFbI=;
 b=yNM1n1kD7wbPtxiWcVv8xLt7ymsH6Pwa688y9bCncoW/t7AWdGSJ85plc+5Bz5oOVW
 aV08PBD34JIl6AnJMKUuLQDCMPzfjq9f3wtpBMM3XbyRQQQdhms9mWJ/gyI+5Ghx6e4C
 N9Q66qh++tfd8yNYBHzIhJvSbsD/NxcDMAqd2m8L0gBAgRVvidHtnEubHcv+awA68e4o
 T5uslXrcbaIMrZKLJf5k1gWB/nw4K4dyZyACBgHBPUctyGTnLVRLTKplay283H6KRt2n
 nY3GdAnDls7XOxnfOBH62szBeaSH74dPmvC8URxmVWZBOXPHd6vFrbVH5XSuLphqWHc5
 jD7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796382042; x=1796986842;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=GL3Prvmmy2+uTiQUdTg7WCria/ouDB7sTwRrChnUFbI=;
 b=pa8WMW8QyfZDjs+6Tq1zFMawg7y7jVJIjFid8cH2HuhISWvCuoFZuoUBENudGutxdD
 K92iseMqrl5qdRD5ocl+BW2YVph3onzTDQ/NIUCZTG8+YFGMrIOJOUWrRc5C+WfKaVsn
 7EDk2v3kZKqizkzeN1joI33u6npfMfSK7/JNYRRPgxeyhvzLSEcSsBq9CqljSGbDbo9F
 zw3yQg8NwgCpFJxuxLrnjkVS5f9s6G/9LMusLBg7coqYviAU91ExscHUQCaeIHu5rmTN
 JPiW7RohCiocqAEz3B6pMNUZngxBRQNsMUTNO5NiGx7rIROaRD+FjY+ZXbd6Y4vIACfD
 /+Zg==
X-Gm-Message-State: APuU4Z8YysyVl6xotvwW4tRm2WXDQMGxVDOiV1TxiGPZ9hVQ0HvY6B04
 7KnbIcPEyskYglFGWUh9vYd8gLpiGP+IU/RhGak23NvUc0nTW3rEi1di
X-Gm-Gg: AZFdTZfzD0wldwPlYwjL12d7yOvUQl9Hgwwcr8X+r6wYYO0WJCfl6/XPvbpXeN76t4G
 YevlpSlpE4xlIRqrJrYGQWHFsBXjz2xDUWZftQE1R7JDWsyPJ2hKV+E2s49n2ocRYnxGd10ScK/
 Mo/mUpgYGo+pCz0RMlAYChqgIW6+4nDmtASkglx80sacNGnrTiGhNTlolzlDiRDUIQaXydUhxJq
 YOj6ECWQtij0mwSH70OO0EYyMTk8xdZ6jnyXy/SSNL3mY+eHSkDHOGF53dVgwM/kZO1Z/KhbNF5
 2k5LUSToro3BOCt9dZ1zyOzDhhcsdXgFT4BT4xmwTYWtVEy3bTxysTR5HN5/xLJRCHCpXLGjsP1
 n+Tb+b27B/oeq8dI5a7gxksuUQpHf2ojdFPLTpxsJBGF+PPNF4Kql4pWhKtBxN+Nk9Ap7DLadZh
 E2GdupEpipSEO5iw9QvtOBCIXY0ihWlJU6A6M93A0KSDhIrzBBtAeTp2Vx8/II6SYQlRdbSwLDh
 xxXLiNhtAljnceyTlWwVX8SXy1u7HegQhGUsSOBhGr64t0a7BAwVSdI8rmgXN5OcKYdTcvZcC19
 RLn1ejFeMEcEkDJMyd3UfZHtmkaFswKKuP6YCOciiuNwZ4S4y8m+D1EZoKErZjkmd3mjC3oTGTL
 kouYkoHPsd2jqD+eMHIedn+hI2Ilvn40=
X-Received: by 2002:a05:6a20:c6c8:b0:3e2:1418:aae8 with SMTP id
 adf61e73a8af0-41562b15386mr1524649637.72.1796382042338; 
 Fri, 04 Dec 2026 03:00:42 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce1237b964dsm1108559a12.19.2026.12.04.03.00.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 03:00:41 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 11:00:40 +0000
Subject: [PATCH] net/colo-compare: Convert object properties to class
 properties
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-colo-compare-class-props-v1-1-e4c44a07c318@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAyF4auQrm0CM0SCVzEuhk6REmQmrRoTw
 t0ZdfOSb/H+DYxV2OBSbaD8FpO0FjSnCmgK651RYjG42p0bV7dIaUllHjkoIy3BDLOmbOiHMfg
 u9uRdhHLPyqN8funr7W97DTPT89uDfT8ALXD+UnwAAAA=
X-Change-ID: 20261204-colo-compare-class-props-3bfa37d9c32d
To: qemu-devel@nongnu.org
Cc: Zhang Chen <zhangckid@gmail.com>, Li Zhijian <lizhijian@fujitsu.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::536;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x536.google.com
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

Convert net/colo-compare.c from deprecated instance-level
object_property_add*() calls to class-level
object_class_property_add*() in colo_compare_class_init().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 net/colo-compare.c | 62 ++++++++++++++++++++++++++++++------------------------
 1 file changed, 34 insertions(+), 28 deletions(-)

diff --git a/net/colo-compare.c b/net/colo-compare.c
index 9b04b28484..0987e356c6 100644
--- a/net/colo-compare.c
+++ b/net/colo-compare.c
@@ -1354,41 +1354,47 @@ static void colo_compare_class_init(ObjectClass *oc, const void *data)
     UserCreatableClass *ucc = USER_CREATABLE_CLASS(oc);
 
     ucc->complete = colo_compare_complete;
+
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
+    /* This parameter just for Xen COLO */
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
 
 static void colo_compare_init(Object *obj)
 {
     CompareState *s = COLO_COMPARE(obj);
 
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
-    /* This parameter just for Xen COLO */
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
     s->vnet_hdr = false;
-    object_property_add_bool(obj, "vnet_hdr_support", compare_get_vnet_hdr,
-                             compare_set_vnet_hdr);
 }
 
 void colo_compare_cleanup(void)

---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261204-colo-compare-class-props-3bfa37d9c32d

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


