Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97158606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 00:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ub5I81DI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=En9xlJnJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xboGL-0003Yy-RI; Thu, 10 Dec 2026 19:13:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xboGB-0003XU-GU
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:13:16 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xboG9-00088y-SS
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:13:15 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB0722V3930743
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 00:13:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=RiJ9LSohPefhgshwOHrSLg
 VGR865gChLPTPK05p2KBo=; b=Ub5I81DI09RaXQRwXRgxMffgZfFTNHZcPjh8mI
 jBJOIAie6Zqf0Sr83U4F4hp2DIW1FrD1JFX7jq9O/kUvvTAgqIimAdW8zy7dGGYW
 aKFYRxt0fioNpNcd/HzhunZzNpsxiZ/RCvybrE9AOEvy3wzq/+8gvXr+mESDRQ+W
 Q/jvRyu7P+tRuKETj7vVyz00Pi1YPJJSnnBzSQHUcQZ1gShp3Qm8fk/P00OmHy1M
 iZtBsg9WUDh4Kwt+un/9unugNJFUI4PrBRnPseSQcMqUR/LcJQL9rsgBe4SRVuT5
 5KtuG3jZEQFEW0w4W2GFpPqHOQDGn2dNcYW4woN6fA3FOkXw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bp80ms-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 00:13:11 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55d32f54d21so5740331cf.2
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 16:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796947991; x=1797552791; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=RiJ9LSohPefhgshwOHrSLgVGR865gChLPTPK05p2KBo=;
 b=En9xlJnJ1YHFzGhpTaw26a6jtgnXfI1MlkUFzLikNcS6nadJLVH+T8hknrO/x+XjNh
 ezozPqPdDlLPzPHCbXGFCXFVvE4n80NMoBVCya71ZdNQ4ut04wtQt4sWnlanK9sZD/CZ
 azeMRqrjQgAtXBVKuPzdcBfBQrPPN56nU4c4LS8zHp5c7iSQMVRx5MN+gXr7/ElIfQ25
 4DNH+CCQDDQgdJopxxno5+WtHkmaMTBATMFaFJZOLhwykfLICHc/37ITYMpiMN28VDwa
 yhFuHA99+Z0KHLLq8d6XBLZ7ANsgG+pvVe5vWntHi6KpGLGtXUycEX/ilhpUxcJXdZgl
 lb7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796947991; x=1797552791;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=RiJ9LSohPefhgshwOHrSLgVGR865gChLPTPK05p2KBo=;
 b=Z7bhxgPCEGAjC6RaGDmNphEjmrCfAIdTSuxrzJmRciRV6ySijt2o7XdbxVYtDgW+1N
 hV1bf9zI47V0W25VqRT8sI7rb+lsFT2ILBe24aYY58ZZi24hVR5SdMuTWpeBq7SHzy3M
 hDtozgkQgFlv6porNG7AsPA4akB09dPw5lB/BA7Lh8RLi7EKNBCnJUNq5Vvu98kcILXj
 XCoohrpVGHSmiV9JbCefAi+ABcZqlvQAYnikQXgK/LsmPBSXwExum9kZuA+IeJeWiNTz
 d8LGT4+9djzR66t9XVBuKJRW5sqMkUhjigBPR/7vbDi4KCRzywhQ4TwK19kSGMNlqaMX
 Kjfw==
X-Gm-Message-State: APuU4Z+j0GKyvE7OY2VyaopHiGcaYiPE8ICF0qiM+gqQv/5cs5/7GFt3
 tI0EaJ09vYF7qdfAoFe2hivnKzp7FcK0MvrUYGel8Q6Fb3fxr4l5EqtK5WIkWNBj4nFSh8BZx2P
 Oo3NwtEF3Tq6XsV7V/yWfCWwId583yYe2fzT12k3fp34yGCWepaXQnT46MZ3HOFBZkqfm
X-Gm-Gg: AZFdTZcgrxiCZksDaVrWCQu4abOW6eFIbUxvJtjQElYG8yfgdsEWXBeGKSXtMjJvekP
 Dd29IN4eCoRG8ZmDQO5RAylCMxDh41HNoKmWn2GNupQi4klG7Y+pxKjJ2mxRp7EL16dZY1zVizK
 F+Pe+r3pkOqAhwDOFUWHiPsg7G4LMNUzgBjPnkzEzASLJOs6kZblzsnIJO1JrOVB7q9bKZzHgXf
 k24t4HrujdVY3fU9QuQ18nd1vZ3LUjiCTppJ1QvVuD/5ecmTgwG2eNu6CLNJwgFhAb2Q+i6KJEj
 ya7yH2hx/Uh8PStSxqKKAnjr07p4tng8FjGDWhtYMop+YAtYp6hxBE+M2TD8mclqUZiz0qmLP5x
 /4s3A0r0ha2fADs9pOzUthXxsNgeVZI80+e3UL/JoglHTVL6j8QNMQ20W9QRV0V4dK4UiJ/mj/T
 cmuRIOnTfVvQovreDrnllpWWGZ
X-Received: by 2002:a05:622a:44d:b0:55d:2e31:88fd with SMTP id
 d75a77b69052e-55e98fb34b2mr23566981cf.2.1796947990632; 
 Thu, 10 Dec 2026 16:13:10 -0800 (PST)
X-Received: by 2002:a05:622a:44d:b0:55d:2e31:88fd with SMTP id
 d75a77b69052e-55e98fb34b2mr23566501cf.2.1796947990179; 
 Thu, 10 Dec 2026 16:13:10 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a4d7a70sm5407895e9.14.2026.12.10.16.13.08
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 16:13:08 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Thomas Huth <th.huth+qemu@posteo.eu>
Subject: [PATCH] tests/functional: Remove shebang from qemu_test/ports.py
Date: Fri, 11 Dec 2026 01:13:07 +0100
Message-ID: <20261211001307.4006-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX3eYV6LvgXR9r
 gdzqlKWnZCGdjlkA/cm5f2pCBYF1haLyX+VcwGd+++v5YNAqYkWYPLQj1hXWPBVOO9I6iFk79b1
 yc8qQnUZHsuWqI5XUHZpedgP/RIL8kA=
X-Proofpoint-GUID: 4kzktY_Sd7nXQIEoCkKyxnvwcQ76o4GX
X-Proofpoint-ORIG-GUID: 4kzktY_Sd7nXQIEoCkKyxnvwcQ76o4GX
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1b4017 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=rPubDmqH_u3iTbpv80cA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX+aTQy7VvLzGr
 ViF1S7DfhXvtWdpymaOVmZFlrX74T/TT6lQLWfcqNcOUaGB3sfx5cRFc/vRaRmHayhrVYojjdmp
 tNQW1fb4Cw67Of6CfIA3Af2sizaJRssy0Z46Xrvv5DhtOAkPJ6uRw/PkTX6jDUTt0DH74ma00D7
 VzPiPTE/RVCK3mNrNlO3/X4dYkkyf/ZhYUMMPc92sad2Ylw90x9Q6nq+f9dCFP+MZhErNIovO3F
 WFIF6GPlJB9X5DrVwhDiVouP2w1/kzEYyI0gAjeKZTjIrHrbmdthtP63DNkCHcJvbTmNoTUpbzQ
 7bRxUrTD9xpaEc9RGtg6B7WgXJZD3k2biu0JYOjQXZduGn2V8MqB28pXETIqcloXzELrdw7qu8n
 EFCLxCW/5pWzGgVH4eBI+QP3RYQe4vTqp83j8wCrbWCjsoCtuFlEwDMZuvgEyimDf37JOucDQcw
 5j9vG+w6/9hqrSugDDA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110000
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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

The file is a module which is only imported: it is not executable
and uses relative imports. It is the only one in qemu_test/ with a
shebang, remove it to unify qemu_test/.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 tests/functional/qemu_test/ports.py | 2 --
 1 file changed, 2 deletions(-)

diff --git a/tests/functional/qemu_test/ports.py b/tests/functional/qemu_test/ports.py
index 81174a615328..395527a721c4 100644
--- a/tests/functional/qemu_test/ports.py
+++ b/tests/functional/qemu_test/ports.py
@@ -1,5 +1,3 @@
-#!/usr/bin/env python3
-#
 # Simple functional tests for VNC functionality
 #
 # Copyright 2018, 2024 Red Hat, Inc.
-- 
2.55.0


