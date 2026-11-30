Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB08606A32A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 03:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NdHLDc6a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXrqR-0005jH-Mi; Sun, 29 Nov 2026 22:14:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXrqO-0005i7-Do
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:14:20 -0500
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXrqM-0005n2-GW
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:14:20 -0500
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3b405d8f1cfso4768260a91.3
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 19:14:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796008457; x=1796613257; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TxtPsBtahVKoiuPoejCTuTxuFaAEeV+VVMMRDIslIsA=;
 b=NdHLDc6a4+xdcz4PrNHSaCw5ssQFtqVqJ85z3e+qJM0rXjBVYu33mBXzqj5k7WTTpO
 Gyp7CBBqgIjEEP2m/ZcHA7tHABSKTQUJjgkAsHP1QbDApRsxG/HAHHQs7ZxZDjUpSX8Z
 4qsFkPM0SjUR98uMF7IMT0tj9XecQpZunCEngh7HGuCyoDvJMDujyHMArjnyzRsP++0n
 e6fiFDMeepd2pAKqJ3EqMEdA+2ssdbt+OtNLjnmpK6l4JCZXvG5hvJ45ESgZwem/dV/L
 Q1a6jMEWPFAW+gmmufkQXnNpk0z5/rjcDk40o4Vcrc/A4DajyiVgNBA3kAiIQJqAVd0L
 nciw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796008457; x=1796613257;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TxtPsBtahVKoiuPoejCTuTxuFaAEeV+VVMMRDIslIsA=;
 b=nKTJ2vdBmJHc/VaPzGqzMdOt7as9/le5/2EpBrANmLMJaL7/Xy0vsMNgZ/TgRgQUuP
 98DzaFu3y3Q3nCZ7NrtX1MbRCiaxsGtC9oXep7jd30L+NKrMddMogSnQIZuvNX7zbJLb
 ptSwOxWvHfGz4fVzt2Vup0y9rmN8DWWiKXdgBUbYJYHmZvwlZo9Dnum4xEHv41z8j3r/
 aROYbA8UsFbYAvdXF8oBM3MLFZ+dB2XPzPyZx24eJzL8tcTeLnfscYmH2inkkE/C7esi
 8xNw/CLxtxjhDODSoLuYvTfzOS54H8DLMsvrKd1LrGLGRwBD19R/ydxi21gW2GlPVmuS
 Ns1Q==
X-Gm-Message-State: APuU4Z+I7HlsjKnD/HKpy2P1s3VaI+Vhevn5RgX6c8snT8gMfm3Iiwm2
 54nlA52PAzlvsVsoJoLan7O9h11vivLcCE7I6Q2bvOM4MSjOK+u7tXX75VcaXCLa
X-Gm-Gg: AZFdTZdanasD0QjG9yZmHo9saHMyUZi8uFCp46PzlTRhjsXu51bOwqP9IdW2tcE8W8r
 U6Rtk6ldUh1Y8uh5LeAGkYSaW2HaCkZyxrVb+l76Os+tswe9m9pwCfHMNo1xkaU91hdf0Xh/Bvn
 bNTIGtX5KGCAm8Mp221LZP7p/4n0D0XcAWistmhBk7+5hKvDUceUC2B8gZSOR5vJarFXiyLEwxj
 4uf/fc8gobqB+Jiz/hdOkhOYirqqSTzA0gOKaqBxM0SYS2Bts+UJ79WpEe9ueH8yANMZHI++Ypz
 0mMiyPNN0iCj6nQgzBG5QQBKtrNj662LGhHstFo8KL7C7Q3eOL/5lFwb0cuIdECFFZTrreCDjQP
 t3OZYbU5sPeafVq7rl2JiOrn+OBCVds6KdgJNi3rQQ+8l2mjT7KQchL8o7/5k6FuCwHjOOW4KZr
 30xACPS0sShEQ2P+jsz5u33zw1B9PmJbuRalFew225Exd4TPGCBJ+81YFv3fK++b5ECiVVJYGCR
 OipQqDy7vmiaa5zmk+iOU3LxttPnrbOA9G891B+FG9SEx+P4ntazqWU2w6+Ha1QS546taQUbH8p
 6ccSJQhzgIqKq/sz9xJGma15B/jlZUNZs3dibn2WvMQsT4RncnuoCNrcZ+MgROtTlfuNVjOK6CC
 gVvUdx+MOwQmPmjKMUPDqtBhMY93E0yc=
X-Received: by 2002:a17:90b:240f:b0:3b4:a7b8:7d97 with SMTP id
 98e67ed59e1d1-3b4a7b88040mr16384032a91.9.1796008456916; 
 Sun, 29 Nov 2026 19:14:16 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b40578d771sm51761615a91.1.2026.11.29.19.14.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 19:14:16 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 03:14:11 +0000
Subject: [PATCH 2/4] hw/s390x/s390-pci-bus: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-s390x-resettable-v1-2-84ae89a7bc53@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1035.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
three-phase ResettableClass interface by setting phases.hold directly,
as TYPE_PCI_HOST_BRIDGE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/s390x/s390-pci-bus.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/s390x/s390-pci-bus.c b/hw/s390x/s390-pci-bus.c
index 742c95a..2416064 100644
--- a/hw/s390x/s390-pci-bus.c
+++ b/hw/s390x/s390-pci-bus.c
@@ -23,6 +23,7 @@
 #include "hw/core/boards.h"
 #include "hw/pci/pci_bus.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/resettable.h"
 #include "hw/pci/pci_bridge.h"
 #include "hw/pci/msi.h"
 #include "exec/cpu-common.h"
@@ -1523,9 +1524,9 @@ static void s390_pci_clear_pending_sei(S390pciState *s)
     }
 }
 
-static void s390_pcihost_reset(DeviceState *dev)
+static void s390_pcihost_reset_hold(Object *obj, ResetType type)
 {
-    S390pciState *s = S390_PCI_HOST_BRIDGE(dev);
+    S390pciState *s = S390_PCI_HOST_BRIDGE(obj);
     PCIBus *bus = s->parent_obj.bus;
     S390PCIBusDevice *pbdev, *next;
 
@@ -1663,8 +1664,9 @@ static void s390_pcihost_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     HotplugHandlerClass *hc = HOTPLUG_HANDLER_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, s390_pcihost_reset);
+    rc->phases.hold = s390_pcihost_reset_hold;
     dc->realize = s390_pcihost_realize;
     dc->unrealize = s390_pcihost_unrealize;
     hc->pre_plug = s390_pcihost_pre_plug;

-- 
2.53.0


