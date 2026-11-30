Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C3B606A333
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 21:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=VbPAa2Wm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY8iQ-0003RK-13; Mon, 30 Nov 2026 16:15:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farman@linux.ibm.com>)
 id 1xY8iE-0003Mu-FR; Mon, 30 Nov 2026 16:15:03 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farman@linux.ibm.com>)
 id 1xY8iC-0001i2-MB; Mon, 30 Nov 2026 16:15:02 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUI4rR33837297; Mon, 30 Nov 2026 21:14:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=TNV2ZVaZJrLYZGVJWQV2LimsqllFrQTZAJCW9XFU6
 rE=; b=VbPAa2WmBJRfOCR2DqaFO2eLvPnIq889Hzwz4aZstqr9Q1vGobfKcn/gp
 FHHvYL+16qV/SwED8JiTv+PL7tjbtmeU8mb+K/37GblZryqNqX7SHQhArC5iegI6
 K/l3LGoMNM6f5BTHGqI2KDsPZBj+V9sxdOfqfmVF1/FOJu3ymsiDK4Rm5efpINkA
 f6hGSLzMK21Un1sS7etSJevrGbiSm+0sOt/QXmivDdvb3nsn0gM6LM6fT42PeasC
 vXgLjV9C0t81qXK4dww1hIRQBPqXvoGAqRZbNq1nA4esNvupXPJ5uVSR8hyPVt9/
 yF6v/9MZh5nMedbuS3XjADzqBuQQg==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp5swma-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 30 Nov 2026 21:14:57 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUHog721754962; Mon, 30 Nov 2026 21:14:56 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j8a9jxk4y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 30 Nov 2026 21:14:56 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6AULEqsC50725352
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 30 Nov 2026 21:14:52 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4FDC12004B;
 Mon, 30 Nov 2026 21:14:52 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2BDC320043;
 Mon, 30 Nov 2026 21:14:52 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with SMTP;
 Mon, 30 Nov 2026 21:14:52 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 4958)
 id 14B19160E12; Mon, 30 Nov 2026 22:14:52 +0100 (CET)
From: Eric Farman <farman@linux.ibm.com>
To: qemu-devel@nongnu.org, Yi Liu <yi.l.liu@intel.com>,
 Eric Auger <eric.auger@redhat.com>,
 Zhenzhong Duan <zhenzhong.duan@intel.com>
Cc: qemu-s390x@nongnu.org, Matthew Rosato <mjrosato@linux.ibm.com>,
 Omar Elghoul <oelghoul@linux.ibm.com>, Eric Farman <farman@linux.ibm.com>
Subject: [PATCH for 11.2 v2] backends/iommufd: Delete FD during backend cleanup
Date: Mon, 30 Nov 2026 22:14:50 +0100
Message-ID: <20261130211450.3871691-1-farman@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: feWthnqZL69nHi7qops4qTsvML2Tu6Av
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NSBTYWx0ZWRfX0IfGPYHytsj2
 2yIhrSAzr5bzufdhqii9KcDcj02WEDKqeII9x6Gp3UbpmsYiiFmqLV+MQvUGq+CG2NTAaLu48R+
 SllqrMOl01G6pOaGmCsu0nJ8z3i4/KA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NSBTYWx0ZWRfX1hTv+6qubRPi
 xn+7tsUPW9OIA2NC+FtUfYtRlhT4x1vobC2Ha05/yHVMObtXBp46glCi4JnE4jgmYoiaGtcdmKG
 IUOxDlUzE0uWLZGa1Ad4SoVp4MX0vKa10HvuhRamUUjLr5D+GEWGlIVWKfvb6rQXX23R5V5QahY
 S+mGwE3GLXuIMtEmE0R12Zc15m9HKDMhznmbdTPnaUrZSWvHixKZUmk84HsmF8d+Fgm5kx6AZCJ
 PKaoXXzbjgwB3b6D04XY9zyQmx/Pfm3hsI7E53hbFwg4jscvN87HNYCJhITWdGu/gRiCyj88bEr
 ZBVuZXzhCvw9XFjCJpn23SFZbwIafYbyVT2auFuLHUPWHscP5hyKEU46BGE+g3K2zOd5lR9Ptrh
 sjmQJuelZK/cC5m5Urce+MWxB8iYoluWZL9Q67FqAYs1DUUN1tsLpKk9f70Kp/E+/PrKFF+VPC+
 7YudloKr0ApYw2qkRYg==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b0de751 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=QyXUC8HyAAAA:8
 a=jhFRXeUVnMesTlMrKc8A:9
X-Proofpoint-ORIG-GUID: feWthnqZL69nHi7qops4qTsvML2Tu6Av
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300085
Received-SPF: pass client-ip=148.163.156.1; envelope-from=farman@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit de8002534892 ("migration/cpr: forbid saving duplicate CprFds into
hash table") added enforcement that the hash of file descriptors be
stored under a unique key, and will reject duplicates in the table.
When using a device with an iommufd backend, performing an unplug
and replug presents the following messages and subsequent hang as
reported by the host kernel:

  virtqemud[1172]: internal error: unable to execute QEMU command
    'object- add': cpr fd 'iommufd0' id 0 is already registered
  virtqemud[1172]: internal error: unable to execute QEMU command
    'closefd': File descriptor named 'iommufd' not found
  kernel: mlx5_vfio_pci 0004:00:00.0: No device request channel
    registered, blocked until released by user

What is missing is the cleanup of the iommufd fd upon the unplug,
such that a re-plug is able to create a new connection with a new fd.
Add this to the iommufd_backend_prepare_delete() routine once the
user count drops to zero, to allow subsequent (re)plugs to succeed.

Fixes: 2a3f0a59bd64 ("vfio/iommufd: preserve descriptors")
Link: https://lore.kernel.org/qemu-devel/133cca35-7ff1-4010-9ad9-4b3e32ed=
3e17@linux.ibm.com/
Reviewed-by: Zhenzhong Duan <zhenzhong.duan@intel.com>
Signed-off-by: Eric Farman <farman@linux.ibm.com>
---

Notes:
    v1->v2:
     - [ZD] Add explicit close(fd) in the cleanup path
    v1: https://lore.kernel.org/qemu-devel/20261113134335.2451039-1-farma=
n@linux.ibm.com/

 backends/iommufd.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/backends/iommufd.c b/backends/iommufd.c
index ecf4caee1a8..ef3b41e7788 100644
--- a/backends/iommufd.c
+++ b/backends/iommufd.c
@@ -72,6 +72,11 @@ static bool iommufd_backend_prepare_delete(UserCreatab=
le *uc, Error **errp)
                    object_get_canonical_path_component(OBJECT(uc)), be->=
users);
         return false;
     }
+    if (!be->owned) {
+        cpr_delete_fd(iommufd_fd_name(be), 0);
+        close(be->fd);
+        be->fd =3D -1;
+    }
     return true;
 }
=20
--=20
2.53.0


