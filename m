Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE47606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=djWPz3d8;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DRIl898l
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZUSp-0004uP-BT; Fri, 04 Dec 2026 09:40:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xZUSn-0004u4-7a
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 09:40:41 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xZUSl-0002rp-HM
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 09:40:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796395239;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=48od13pypFX9HpDFJZ2LlIZeVxNWamBuGO8qfgklXA0=;
 b=djWPz3d8Y9XO2bKVZcRElK9IPYcYTn4taWefFRIUnQlRGB7HgWt6/1kPaAbyIZbA5t9PLO
 skQmAJCnUggmIlAZy4U6Jno39psCwSSRBZbRXQc8pHtMUJxxw08NG62pPx1oRmIv11Detl
 +k8ocGCKfrRJnHmPisCjnHKvYUwcZS0=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-345-UUcGng9ONiebZ3UVZt0CqA-1; Fri, 4 Dec 2026 14:40:35 +0000
X-MC-Unique: UUcGng9ONiebZ3UVZt0CqA-1
X-Mimecast-MFC-AGG-ID: UUcGng9ONiebZ3UVZt0CqA_1796395234
Received: by mail-ej1-f71.google.com with SMTP id
 a640c23a62f3a-c5207d70396so78028566b.2
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 06:40:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796395234; x=1797000034; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=48od13pypFX9HpDFJZ2LlIZeVxNWamBuGO8qfgklXA0=;
 b=DRIl898l4vPAItGATZ3N93lM6dVezzVp1eTCdlI/aEXGwGYoQRKzIusr0twZ2WZaBe
 jofm6/xn7pJOZIiTtIFQ/0epgCrDfvYA7sYclI0e1DcQWuJQDABpQX2NsI9RPdfzmghQ
 pLJyfdJnKY+cse57TwJuFXmJV8uNWbSxfKQr3SNYlahuatt+ToriJxvugXv04IQE6GYz
 Bm/kmrem/y0S5QD/cPFnAM1ATJC2Bn3XdCYoC8JkX/u6xKJ/vGskg7dQimwaJRIF2R+C
 ZknYbeMp5zYm9AX4IhGd967DS1l3oJZamIWwat5dW1nWhZXzyv4q84K6zscjALA1cgzt
 e4fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796395234; x=1797000034;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=48od13pypFX9HpDFJZ2LlIZeVxNWamBuGO8qfgklXA0=;
 b=eJ+D1AjXhK6DbNTDm3V8wlaAOOyndrEmDY8HlRg0JVICujtVEmXWRW95g8X8o5ZVIK
 DT9+nmxTWTjEHv6bx+pDNNlPa3Yade8PpSL0D3C9o7bSwCzmGYSggDgeOGZLAdHE5M5z
 FaB2UjaGe6vgYIqOzY3AkReEIIzPi3j39E3jAZUa+xsRgOqF/752fmWbG2ke88vY/AsS
 qLWyRJBS1Dn9HxKzikbwVg161pNzYZgDZq8oeFcus0raX+C27Tcy7LJXWymyldaues32
 ARN7tFAiUbc3tSKw8JzmixPQjDlI/qQ1wmwqRqUBVeTUYReZBgLz7xvqP6rguJZ7TT7S
 YHGg==
X-Gm-Message-State: APuU4Z9YF5ka+MQ1k8nbDOaCYt44LCIC38lZgQ+9QJK0AXaA4V4vaB8o
 5CSow8arMzyJ88BjrzPAJrxkNr++lZY6+kqVnDaDBgFDM2c4Sn/IxN0WbekhM0G7s+vxIwQEvww
 krNH1TmVV/zs4ehn7P9uEXZrRgZmfvDrWeMk+05p5MRRPo4cukJdq7I8/
X-Gm-Gg: AZFdTZcqGGeabrSex2+iLuHAnCaBnBpRDkGyJqe++p8h4AESmI+ugPRY197212Fs4ST
 v/F+O0PDrFY8q4fxzuDDcegkUGaEEMTkotOUstJeAyQfP5Gc1IiTVmQNMFIoK5YwW8JH2N/wA1m
 3uTLEEkL2VvUjB00L0FcskfdRjqrMYsivHhMz+80w2R/M2lsopF3rNAOXSbJAcMzMf3RLrLdPke
 MW13lseXBz7et+A+sOhPM7dyw5ANHPrKpm5tyssLZDG12aP/xDaTSjSNSlgmy3/WA8o3YEx5oWk
 k5/FujMrGoC0aRaVCSdAVrOjDRu6CzcfCVJHngTVo/v7IFvILr1RwKntvdCH69DNpAydohxIUvx
 MD7mwMb5NSw9gASn6vWNcK6gClXgBw6igBafWkLuHZYCKl/DwZWlji8OMpodKqzFgozo9db9tnv
 gZMTMlM2UT
X-Received: by 2002:a17:907:3e92:b0:c4d:28c7:eb21 with SMTP id
 a640c23a62f3a-c52625407cbmr175932666b.29.1796395233960; 
 Fri, 04 Dec 2026 06:40:33 -0800 (PST)
X-Received: by 2002:a17:907:3e92:b0:c4d:28c7:eb21 with SMTP id
 a640c23a62f3a-c52625407cbmr175930866b.29.1796395233567; 
 Fri, 04 Dec 2026 06:40:33 -0800 (PST)
Received: from ani-lenovo.lan ([106.219.132.61])
 by smtp.googlemail.com with ESMTPSA id
 a640c23a62f3a-c526cc094f7sm65626166b.73.2026.12.04.06.40.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 06:40:33 -0800 (PST)
From: Ani Sinha <anisinha@redhat.com>
To: Gerd Hoffmann <kraxel@redhat.com>,
 Stefano Garzarella <sgarzare@redhat.com>, Ani Sinha <anisinha@redhat.com>
Cc: qemu-devel@nongnu.org
Subject: [PATCH for-11.2-rc3] igvm: push the new cpu states after igvm
 processing into kvm
Date: Fri,  4 Dec 2026 20:10:16 +0530
Message-ID: <20261204144016.34725-1-anisinha@redhat.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=anisinha@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.142,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Once the igvm file has been processed, QEMU has new cpu states. These states
needs to be pushed into KVM before finalizing and locking in the launch state.
Fix that.

Signed-off-by: Ani Sinha <anisinha@redhat.com>
---
 backends/igvm-cfg.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/backends/igvm-cfg.c b/backends/igvm-cfg.c
index 653f79bef5..7967087ff6 100644
--- a/backends/igvm-cfg.c
+++ b/backends/igvm-cfg.c
@@ -14,6 +14,7 @@
 #include "system/igvm.h"
 #include "system/igvm-cfg.h"
 #include "system/igvm-internal.h"
+#include "system/cpus.h"
 #include "system/reset.h"
 #include "qom/object_interfaces.h"
 #include "hw/core/qdev.h"
@@ -68,6 +69,9 @@ static void igvm_reset_hold(Object *obj, ResetType type)
     /* cleanup existing memory regions first */
     qigvm_cleanup_memory(igvm);
     qigvm_process_file(igvm, ms, false, &error_fatal);
+
+    /* push the new cpu state to kvm */
+    cpu_synchronize_all_post_init();
 }
 
 static void igvm_reset_exit(Object *obj, ResetType type)
-- 
2.56.0


