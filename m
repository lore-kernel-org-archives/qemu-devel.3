Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB46606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 03:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2oCqTxB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXrqT-0005jZ-75; Sun, 29 Nov 2026 22:14:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXrqR-0005jD-Gt
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:14:23 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXrqP-0005zk-Ug
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:14:23 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b4a93d0814so3662715a91.1
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 19:14:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796008461; x=1796613261; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1EV++6L6w2ddtcWQofBxo9fztSbXDtKpMtMfoI0e5a8=;
 b=p2oCqTxBrgG9ZeaP2FIWpjGBDFMUdRQ4ZVil4odYYngrI0Ucw5SG5OA8LdwNT0ZTPr
 abz51C2Q/9ald0WZOI0sAN7xpk8uoeznPhQAgzao1Qfw7icqn7xwEF+llYWXf3NQV7SI
 2GhuZiPIYWw4e4c06QUefIt7ftUcN/ScQZ0GSqVl/QdB42iQg/6FiH17PTe5jAL/z8JT
 /dKCSczbZNOK85zLGdRXU7yLRCy0KkAk9RDjGB/EPDJs/sjsTzvAbhhjD8TssWoEQ44I
 wCdzYcJcIXz7vtSHxbgnNbLu9KJqErZnl1dHwxHLSV6XOtygcH8NcEOGOaieF8USN2lF
 KDcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796008461; x=1796613261;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1EV++6L6w2ddtcWQofBxo9fztSbXDtKpMtMfoI0e5a8=;
 b=O3ifl3Q5tMYnrs9Jaz8WeyRYZOIJlfNRm7G9mBQ8XISz8mIhhka07vIXyLRGlXz+v6
 gHDOWff3Fart6m2XFH21+YFyepwT49NEWbc6V4AFUqpi/fdyiyriU3ocPKIzPazWvDqa
 u1ZLQTwlfYn5fVOMKA2FYi7zFRv2VOpHrSDep4HrjLV48T6lsLjyAYpQ/fOvtRev9ioU
 5Ovm6mURenO3f53q2Z74M2Lu/54uQh0vbWt/gPH66a0I5OoNRF2kYU9bTFXTGHCiCmLe
 GKb4BtYlBBmARGp1KMbUZL7eZ9jSBGQJTo2Ghy61XJ+eJn3c0E3TIp95Rk9vW7hv+ZHz
 A5Wg==
X-Gm-Message-State: APuU4Z+QJuB86YbzghLdS6ZuVjXrCETzEvI7TOu1QXBSqD3TAfI0Z9/P
 2kKGooRR1dCrYirf/qyxQf+JDJFWGvp6a/EX7nC6RfC0qZVMe9X3JRJwls5ptvY2
X-Gm-Gg: AZFdTZdrGqw7CxnOKzxtOLCxJNzBboWOylvJ/xch7Q3E+d9BG8Q4toNRDnyu0NyMuDr
 O+r2a394+flnvEYT6qBCg7s4Uvze1Xy267ByFP5H1+ufN12JQWvnFXf6c6TNYeTmYxJY4snBxyM
 ghF9eBIpRXwbonKWsTH4h0CFhhzrvIKCtXHWDcVG5MhZYw1xIXsLoOVUsb9b/3/v/XnnOf7uJI5
 MPtSIePs3F9kdcywEzXH/wfy/mQUyIbPad+29fMYSW3amqKqObFs9uO4S9l6LrKEIZh5Gv6HbMY
 TEx8TVR/Gd72ThAWPAXcI9JLoiPVqKswm+V5bZvDIFiI/ZjzbByce7bvORTT7QVY8zoW32t1nMq
 bSvonuuidi9v5IqsxENrx9npvzXqsjHk9TUysrZdubCAkptGEYcTWcDHSGSGjgngo5ye9fd3CXX
 C3BbDfgq9hyImXk/h8jA5s+JE3nvrY91hBypT1B5vCC02aqBjGB5qntpqLfQDHhNxRdie8Fsp5D
 p9oxUg/ycYX1oxPmij8yZMuOsvJtZIb+atUTacl0tjjckK6sTf40+EDJ0ZsUE7ikPfr9aH/E2Hk
 n6Nevwv1rmCzFjoLo1DneglM+ChTMvqJqfidPPlkQqkEB7Q3qWBurLZLS95t5kvHYwKqceVVbqS
 bF2Vqz0bMpBX2eRP2NmtFYiP3tDTj7l8=
X-Received: by 2002:a17:90a:ec88:b0:3b1:3e7a:6d8e with SMTP id
 98e67ed59e1d1-3b41c8e0c73mr27789800a91.10.1796008460552; 
 Sun, 29 Nov 2026 19:14:20 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b40578d771sm51761615a91.1.2026.11.29.19.14.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 19:14:20 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 03:14:13 +0000
Subject: [PATCH 4/4] hw/s390x/event-facility: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-s390x-resettable-v1-4-84ae89a7bc53@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1034.google.com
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
as TYPE_SYS_BUS_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/s390x/event-facility.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/s390x/event-facility.c b/hw/s390x/event-facility.c
index 184c469..acccba0 100644
--- a/hw/s390x/event-facility.c
+++ b/hw/s390x/event-facility.c
@@ -19,6 +19,7 @@
 #include "qemu/osdep.h"
 #include "qapi/error.h"
 #include "qemu/module.h"
+#include "hw/core/resettable.h"
 
 #include "hw/s390x/sclp.h"
 #include "migration/vmstate.h"
@@ -426,9 +427,9 @@ static void realize_event_facility(DeviceState *dev, Error **errp)
     }
 }
 
-static void reset_event_facility(DeviceState *dev)
+static void reset_event_facility_hold(Object *obj, ResetType type)
 {
-    SCLPEventFacility *sdev = EVENT_FACILITY(dev);
+    SCLPEventFacility *sdev = EVENT_FACILITY(obj);
 
     sdev->receive_mask = 0;
 }
@@ -438,9 +439,10 @@ static void init_event_facility_class(ObjectClass *klass, const void *data)
     SysBusDeviceClass *sbdc = SYS_BUS_DEVICE_CLASS(klass);
     DeviceClass *dc = DEVICE_CLASS(sbdc);
     SCLPEventFacilityClass *k = EVENT_FACILITY_CLASS(dc);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = realize_event_facility;
-    device_class_set_legacy_reset(dc, reset_event_facility);
+    rc->phases.hold = reset_event_facility_hold;
     dc->vmsd = &vmstate_event_facility;
     set_bit(DEVICE_CATEGORY_MISC, dc->categories);
     k->command_handler = command_handler;

-- 
2.53.0


