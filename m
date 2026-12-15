Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF64606A327
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 21:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H4t9hdon;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QXtlQcDv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xda9M-00064G-PB; Tue, 15 Dec 2026 16:33:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xda9L-00063N-7w
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 16:33:31 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xda9I-0001p9-Nn
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 16:33:30 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGqF02376123
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 21:33:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=shsBwqWK940aaKqcnU9UKD
 BdMKVn7ygsL9SeBJuET5k=; b=H4t9hdonGNCI7YWsse6OD8lbV01zomDhdvB34K
 EvwxDx16N95shjrh91/iMzs7oa3uq1RdS3D/yVruZjZDxlHySVTXfp7ahgUNMT7v
 qky/m0WofSdeMI9s1OpDAKy9KRe6cCNEAqas0pdWTDe5vpdmGplAvbk63TECkn1J
 ZQLshk6dMDy3CWNSdvq1yHfGSbzKlMybLen8MWEAyhjgZ0B2XOCfiGMHMP15yDqq
 CHr0tqwBB3lpbHr8C8RxSNCLzLpz2p3kWqXHODBCpGutYBgqX/QY4Mj1shEWMWUe
 fbMz4PbrL2eiR5XdUEDWrLCHKldXNxDw+ssNL/VKsUfo5aCg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f0kc2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 21:33:26 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-544019b1831so21903211cf.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 13:33:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797370405; x=1797975205; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=shsBwqWK940aaKqcnU9UKDBdMKVn7ygsL9SeBJuET5k=;
 b=QXtlQcDvuD23/uYZh4i3CmEgD6bz5bLsfqkjtVnOSJeJimAgLhemQFk6ly5OM1ils7
 Zo7Vg72eM7hiZvNGG+4/iftFd46Q2W7p+8+XdGe5VrT+Q3wZBqb+3gXb7FSZ8NFsgHPF
 lQ31uAmw0rdbNuiqOGS0AlPoA9j7AeoSkj//BVShmrIuRe2MCCDJXyVf0/sJhrXiNDQ/
 JWFkNKrS9ahu1A88xuVHVlVNw5ciIhSJB/dhC2zlPHnKiYyMwpmkzjYmh3ntigwrCrgU
 5tfz4lPtw9Da8w0UgRSjtf1XGT2iHuiSfBRsXDYz4TlTLIBVwvQxLNqICRn8uZ5WIn3v
 GK9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797370405; x=1797975205;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=shsBwqWK940aaKqcnU9UKDBdMKVn7ygsL9SeBJuET5k=;
 b=LO6UV+hNMxwrZPxZIWVa9lx/xYxed4HtFy8HJ0tHZjVOhXXZ9HIzY13aMw0ugOrJTE
 UxpXIRxQZadmcGOz75NY2EpeogofUJuevCIm49l8QQ7j061Pv0iMYyM9MvlOnEVkxGrd
 M49Y1Xv+gFWCYV19sebymuUBW5L4PwzC+E3L+0kOW72I+yjYIim7I/Z3kzrWNZlrB6We
 6Kn4n8EeSQyWboaaYKczHG4qOgXz6lBUGJsE9SS9IqTDNz3QHhdl85fxiCKKEGaI37BB
 oJ6B3l/vlxOzSXxdnwnUjZEIda9a+x5eHQCQYrzMUc1cUA0SU+vmUvrHfvNICQcgm3mf
 q6/w==
X-Gm-Message-State: AB4q+uEXhWVEmuLjz8Ie59xuOzKym3sIgbmrcLFl+1tKniH/xGuNo1eg
 W0ZdKbngtAg3o6LWGSLy2+/1MIfU6jScCEDlsYQfIucJqqDD/B7RktuFoIp5NcjFa7HojA6H/x1
 eHHu+6i8rvqONLHOIyjnxkysjCp3WTurcrsrAS6fCn01PWQS5BPXR9cX2cUaJAIIrYeGX
X-Gm-Gg: AZFdTZfErzlXfFcOqBlTzWVsG0EzUyDJ+53dB3mbISK+PeshY5tgWEaZBIttUzuwMhw
 EX6+D89kIzN+Lp1DhzrvlcqkA8gF3Z9buLWFQe7FoGO4qM4DH45WvmUNjkHOv6n+Pk1edB+s9u+
 4KOrVQTO8y0YCCtTz/Q+PilgpdiOPifkZmkRJCqPjgtKyHP/Y0BRdMDSRabYy6x81zLm3NsPNna
 Q9ES/iHP+Q+qHMQjJ5U4dmClo7YvHWxgJqeBh9+4yWpplpdPA2JEYMLRf/FvPr1OesDThZFmTBr
 ihFJs9UkwKq3arhnprp+mypwl9Qi7l8K6XYknKy9KOTUPejQ2pAN1HbpuiuunD4Y6+HEKBRmHM7
 9aWuzdprJPnO/5hHDHtWIdjo4LrruAgFKTpAp8t2/anCNG3KUgoZL3dK6ApOY1JiE20S1C2gEp0
 aWy2sADK+jAp9YCzPEIWjZewOQ
X-Received: by 2002:ac8:47cf:0:b0:560:29bc:7c20 with SMTP id
 d75a77b69052e-5603ddf1aaemr13241691cf.47.1797370405246; 
 Tue, 15 Dec 2026 13:33:25 -0800 (PST)
X-Received: by 2002:ac8:47cf:0:b0:560:29bc:7c20 with SMTP id
 d75a77b69052e-5603ddf1aaemr13241431cf.47.1797370404664; 
 Tue, 15 Dec 2026 13:33:24 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd92e49c51sm9723755e9.6.2026.12.15.13.33.23
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 13:33:23 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Stefano Stabellini <sstabellini@kernel.org>,
 Markus Armbruster <armbru@redhat.com>, xen-devel@lists.xenproject.org,
 Anthony PERARD <anthony@xenproject.org>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [RFC PATCH] hw/xen: Remove dead xen_set_dynamic_sysbus()
Date: Tue, 15 Dec 2026 22:33:22 +0100
Message-ID: <20261215213322.71121-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: aGyuAcJTrP2-3mhFE-lzUmMCCkW4GmjP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4NSBTYWx0ZWRfX5fEhpWfJ+2bB
 b7uHHq5uBc/raGIUqSUX09X+o31Vw9407V3G+Jrury/wMDzQ5sHbsx9ig/SlK4frkSyX2jifVLn
 XrKQnIk935JQM6PkeFUkGuKzieq8XNs92OxuIMVfW/1UaoxIAaDpc7Tj0okXZruxq4OKsIAfUbL
 K+w7lg/T03QE6rn8X4wsgcHQhJou8dNKxNiBW2lyJOn5U3kTnthu7Aje0RwyWGSk8QZ54ZCFD8Z
 meYmAbRXix7rbFLNUZ61Wr5ghSGou5NFxfPzsUKckOkGJY5bwb20Qc6+VP309Dlttea+rwcRyO2
 J7PUqAci12iRYTLq5QkuApFHPltWvpSRxHRfQFkHxza8gOG7NpBXR2alWoQNa7tg+2H7nOqq83x
 O7n+kQJWRnnqQZmcJyhZs6SeCl98UZ3huEt8854SPVprzrAP6E5EFWR7eeZ34KrI/UleUqOml4y
 nfzZvzBsXiaM1b4u2rg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4NSBTYWx0ZWRfX/yC0J3yTuRUq
 StzBFuvqm+RX3xGz0WqmZ+IucNR+APkqqGOVP6rY+xMSi0OAuLhNpwi8ZrleMIYdQigervuzY21
 yI+cla6U/g4or314Bn0XbWwP8pIZwUM=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b21b226 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=-J31N3aERdEwpNg_7ckA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: aGyuAcJTrP2-3mhFE-lzUmMCCkW4GmjP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150085
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit b1b68e1094af ("xen: Add only xen-sysdev to
dynamic sysbus device list") xen_set_dynamic_sysbus()
allows only TYPE_XENSYSDEV, and then with commit
74c505c6fde4 ("xen-sysdev: Remove user_creatable flag")
that type can only be used internally by xen_be_init(),
so the allow list entry is dead. No machine allowed
TYPE_XENBACKEND either. Remove the function.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
RFC because I'm having hard time figuring how legacy backend work.
---
 hw/xen/xen-legacy-backend.c | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/hw/xen/xen-legacy-backend.c b/hw/xen/xen-legacy-backend.c
index 54af62467258..e227e528f8df 100644
--- a/hw/xen/xen-legacy-backend.c
+++ b/hw/xen/xen-legacy-backend.c
@@ -25,7 +25,6 @@
 #include "qemu/osdep.h"
 
 #include "hw/core/sysbus.h"
-#include "hw/core/boards.h"
 #include "hw/core/qdev-properties.h"
 #include "qemu/main-loop.h"
 #include "qapi/error.h"
@@ -576,15 +575,6 @@ static int xenstore_scan(const char *type, int dom, const struct XenDevOps *ops)
 
 /* -------------------------------------------------------------------- */
 
-static void xen_set_dynamic_sysbus(void)
-{
-    Object *machine = qdev_get_machine();
-    ObjectClass *oc = object_get_class(machine);
-    MachineClass *mc = MACHINE_CLASS(oc);
-
-    machine_class_allow_dynamic_sysbus_dev(mc, TYPE_XENSYSDEV);
-}
-
 void xen_be_init(void)
 {
     xenstore = qemu_xen_xs_open();
@@ -602,8 +592,6 @@ void xen_be_init(void)
     sysbus_realize_and_unref(SYS_BUS_DEVICE(xen_sysdev), &error_fatal);
     xen_sysbus = qbus_new(TYPE_XENSYSBUS, xen_sysdev, "xen-sysbus");
     qbus_set_bus_hotplug_handler(xen_sysbus);
-
-    xen_set_dynamic_sysbus();
 }
 
 int xen_be_register(const char *type, const struct XenDevOps *ops)
-- 
2.55.0


