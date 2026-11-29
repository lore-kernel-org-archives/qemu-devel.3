Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7410F606A31C
	for <qemu-devel@archiver.kernel.org>; Sun, 29 Nov 2026 09:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K2e6ym5r
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXb1J-00064V-7t; Sun, 29 Nov 2026 04:16:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXb0e-0005cF-GH
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 04:15:51 -0500
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXb0b-00075i-Qh
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 04:15:47 -0500
Received: by mail-pg1-x535.google.com with SMTP id
 41be03b00d2f7-cded697ba49so705984a12.1
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 01:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795943744; x=1796548544; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5epHcHIXv5K0m0ZQHxw7FfgYCy0Qg0SEZAIf9dLHBZk=;
 b=K2e6ym5rk4IAMxH0xAfn1YyPTF4eO9rCBxuaQyC0DpPFU5JNSS6+HoB2WvPBkaPIH6
 Z2xXzWX24PPZAECcR9NrVV6jTLO1L81IsVSwiTcLaNasJBUJz9hEtt+BPxSOYp4BwoqD
 FHu3Z2QbvQzFb0IP4lG1S9wfRSEIF4x9zxBepEojJ6+n76XrEb2rfSVHFThtIuhHpoHx
 S75RcExUWrvVyeoVWbXbM1oNg2yC0pV/Ibhmu2rxGudUgf4ujFpGQAPanrJbQ90vv6w7
 thtjdQEv1XmNOeV2Wy5l/Di7tJrz1ltFn7YRTl41fJUFcwD/1edkyv5UxomTzLSkGGt9
 CsNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795943744; x=1796548544;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=5epHcHIXv5K0m0ZQHxw7FfgYCy0Qg0SEZAIf9dLHBZk=;
 b=J1V/bZaabFpyP3QSHzzu7IVZ+9s3fNrMt2mryvMO8zztm05jP2pWYzEhzzODtPfOW5
 eCI/68kBYL5WO4WHVqmmCVSKn2xAAd64J/XtZ42+bErfXLFqJIHiZ64lLJ3Z53N9NXlc
 cVDFqX47oFYK+aV0VEJEKETpYyEZmSebAFoOzGsVBOi/pf8rzdu3BHV4LVgZ9g4ywTPH
 RYMchLtplEv/8AwbmoBFqVs84iAuc8Oj5W49wKU621kSh8lqI6hxw8NTtEHB23rGkDJN
 1OrRfvCwCQ5Nv8D5nIl/SJsgzlBzV4o8uZbNIc7rM/vWxycwe5l86MsAlqiPNx36sdR0
 yccQ==
X-Gm-Message-State: APuU4Z+nhiUwoNV3qfJ0HF5Szi+QTscGT2J3PPxfsG2Kv7JbyRca2xSd
 Nigdb2xuM/zS5oRYGbgcwqCawvaIFCm1xdrvhKSG14obqiWGQTyClP5j
X-Gm-Gg: AZFdTZdMMs9KTA9bqmWmlDtR2y2KhnU6rskFOKC0gqRk4uVqqT6VS7nens0sM6TEygw
 ziqVfP+8MU4fdbCsvE6Arc4LBLIL2NerE+mxfvpMETPnqv/ET3Zjr6YBFPmdux6qwUvkEcvDvhR
 +Fud7vFD8MMTg9ARNcnK2dKQgiZ/hyUqhZkj9RDjmKRgavMNICFpgLZgLkA9TMATQI9Z60dlxVh
 q4jjVrJvIQS3HeQEALiMyjrMd/BTW9U4y7ZMtNQdx61oQi3bWAz6wufUiMZfud56PJ9CyI2p/cO
 6/B27h94/UtkSBCG1CbBtvTqWJTJaeYTj+/SfGmq5TTkDq9aSsNqcB2VdngWlb6ZoEqPfRvSAp1
 1iWAEXVtiNUsP0Ff39w6kSZf7xWkNpj6XoloNypUEZWr84EbhaICWz2obSQe5BVXdoHo0FyGHPb
 wPwgZylaz5z+XAa0xSLjE628qdvhPtNgxg1jbejsQfmcIMBV+vAW/cgtqlLLZcS0sEt2uxQlS16
 XJj0xwv3BHs3b6FKxz9NXPoR6S0c5s1pr7SqDSLtbyhmLvL6AgJYbI4hwCPz8nIo2TV8HWxb8oD
 vppeHPy3AEbETz0cHlvj+0w0jRtt3LgHo5U4vmXgVxcFmboIkyV3mGACBjVLdzF84xN+bOJY1cb
 1dF9d4eig53L26z7//rilgk7VX/f+idXk
X-Received: by 2002:a17:90b:2e4b:b0:3b4:12a9:2d8 with SMTP id
 98e67ed59e1d1-3b41c7c227amr29901350a91.2.1795943743984; 
 Sun, 29 Nov 2026 01:15:43 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405ffa98esm49454575a91.17.2026.11.29.01.15.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 01:15:43 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Sun, 29 Nov 2026 09:15:41 +0000
Subject: [PATCH] hw/uefi/var-service-sysbus: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261129-uefi-vars-resettable-v1-1-b5d9c3997ce0@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMUQrCMBCE4auUfe6CCbVBryJ9SJpRV6TKbloKp
 Xc36uMHM/9GBhUYnZuNFIuYvKYK1zY03uN0A0uuJn/wvXP+xDOuwktUY4WhlJieYIRwzKkPHbK
 jen1rXa2/7GX42+b0wFi+Ldr3D3gXIWZ4AAAA
X-Change-ID: 20261129-uefi-vars-resettable-e775db674ed1
To: qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::535;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x535.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the three-phase ResettableClass interface by setting phases.hold directly, as TYPE_SYS_BUS_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/uefi/var-service-sysbus.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/uefi/var-service-sysbus.c b/hw/uefi/var-service-sysbus.c
index 6564963..5886db7 100644
--- a/hw/uefi/var-service-sysbus.c
+++ b/hw/uefi/var-service-sysbus.c
@@ -51,9 +51,9 @@ static void uefi_vars_sysbus_init(Object *obj)
     uefi_vars_init(obj, &uv->state);
 }
 
-static void uefi_vars_sysbus_reset(DeviceState *dev)
+static void uefi_vars_sysbus_reset_hold(Object *obj, ResetType type)
 {
-    uefi_vars_sysbus_state *uv = UEFI_VARS_SYSBUS(dev);
+    uefi_vars_sysbus_state *uv = UEFI_VARS_SYSBUS(obj);
 
     uefi_vars_hard_reset(&uv->state);
 }
@@ -70,11 +70,12 @@ static void uefi_vars_sysbus_realize(DeviceState *dev, Error **errp)
 static void uefi_vars_sysbus_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = uefi_vars_sysbus_realize;
     dc->vmsd = &vmstate_uefi_vars_sysbus;
     dc->user_creatable = true;
-    device_class_set_legacy_reset(dc, uefi_vars_sysbus_reset);
+    rc->phases.hold = uefi_vars_sysbus_reset_hold;
     device_class_set_props(dc, uefi_vars_sysbus_properties);
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);
 }

---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261129-uefi-vars-resettable-e775db674ed1

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


