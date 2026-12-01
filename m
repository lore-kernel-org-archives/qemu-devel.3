Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3BA606A32A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gfjMweTC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYOC9-0004e3-M9; Tue, 01 Dec 2026 08:46:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farman@linux.ibm.com>)
 id 1xYOBl-0004cg-GQ; Tue, 01 Dec 2026 08:46:33 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farman@linux.ibm.com>)
 id 1xYOBj-0001Qs-Jt; Tue, 01 Dec 2026 08:46:33 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1D5E8M1835955; Tue, 1 Dec 2026 13:46:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=+ptFE1eN3ov4vxSGAOAONJAJISdylWq8T/FAajBe1
 oM=; b=gfjMweTC/ZH2NHQmhwqX7bdRiP6xhNrfTYIEbfeowmI4oq49cC3w7sq/x
 FLhXc6ZZUlkNq9XLOE+MD1zhAWvco5ZE9qhPqOb2MBHfOgOaFX49ncZrZPwe+Hb5
 PYwKVNG6CNCyifkpmKm2m7L4XVQj00Ri6Al8Y8OIcU8hXPSAb53ZHp29FMOFu8Im
 B0CTuUCGTC0pDinrybDkU85Qkd/bqHJsdRsGP5fE1zM8q91aP3MSyADtmfpsfpDO
 F3Jf2skkstmV4hWieott4m7hXtiZa2/AzvAM6OtLPTJbOjhW1gGOgJVaZp/OEspQ
 dKIaQ5uIrD06RGm2O9xYT+EzPaIhw==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7mckckb1-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 01 Dec 2026 13:46:28 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1D4K89455751; Tue, 1 Dec 2026 13:46:27 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j8bggh6a6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 01 Dec 2026 13:46:27 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B1DkPJV10420990
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 1 Dec 2026 13:46:26 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9090558063;
 Tue,  1 Dec 2026 13:46:25 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 63B675805A;
 Tue,  1 Dec 2026 13:46:25 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTPS;
 Tue,  1 Dec 2026 13:46:25 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 4958)
 id 3616A1629A3; Tue, 01 Dec 2026 14:46:24 +0100 (CET)
From: Eric Farman <farman@linux.ibm.com>
To: qemu-devel@nongnu.org, Yi Liu <yi.l.liu@intel.com>,
 Eric Auger <eric.auger@redhat.com>,
 Zhenzhong Duan <zhenzhong.duan@intel.com>
Cc: qemu-s390x@nongnu.org, Matthew Rosato <mjrosato@linux.ibm.com>,
 Omar Elghoul <oelghoul@linux.ibm.com>, Eric Farman <farman@linux.ibm.com>
Subject: [PATCH for 11.2 v3] backends/iommufd: Delete FD during backend cleanup
Date: Tue,  1 Dec 2026 14:46:22 +0100
Message-ID: <20261201134622.2249501-1-farman@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NCBTYWx0ZWRfXyDT4OoZPK7ZO
 CMM438+KEXQhitGPqGiRHmJtD3inE4I4mOdijDh+2SebfSThxaF5MhW9FgTlkVMngn2FGErAGf1
 Y9jZND4PxDHmiX7o76qKXZ7cYaBL24w=
X-Authority-Analysis: v=2.4 cv=MtfHeGae c=1 sm=1 tr=0 ts=6b0ecfb4 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=QyXUC8HyAAAA:8
 a=4f3fX1Te3Z49-3__-LIA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NCBTYWx0ZWRfX29hOmE6VztIA
 nnxk8r9kefhQiUgKq3Jny1cPK5aH9DqHNTxftqeKR8tGWSXfWGEe8dTy930WQ4/wLJXsyystMkk
 vFfyfxSpmTdyjPFIyUUVOTztnyQRvyHQAV17S1A1fq40n0pRZZ8haHdOWuVKDbnIjWuZTTQ1yQW
 jMTQrutCBNu0LSO2jtzwn3Brf5ajNpvA/6cwLJy5gDRfuMzClqCmSlR6phMng2aXg3HAMsV4QSV
 BqHMrQP8JygPXFhZsR62rvBprzIaE1ekoB2+Msztp3LvIpdPu2+qkmBoTERvQXdcGp9r0W6X0Vj
 ozgBzcQtIDjLMDFuhznLB9PA6KEwqm81TkFQL2kUGH54mCUL2K2fzqpQhF+5uIwfaKL+IZaggLP
 c85JjDOpcjKBXxypxDpbpiyrrc772Jhw8w6Jx60eV6g7J013rkxAZsbS1mwKc/kxNUudv1P6zfm
 L7y3W9SEbapaOBYjH+A==
X-Proofpoint-GUID: IVDd1y5OxtPIwHCMocHM72i8rDD_vKd_
X-Proofpoint-ORIG-GUID: IVDd1y5OxtPIwHCMocHM72i8rDD_vKd_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010054
Received-SPF: pass client-ip=148.163.158.5; envelope-from=farman@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
Link: https://lore.kernel.org/qemu-devel/133cca35-7ff1-4010-9ad9-4b3e32ed3e17@linux.ibm.com/
Reviewed-by: Zhenzhong Duan <zhenzhong.duan@intel.com>
Signed-off-by: Eric Farman <farman@linux.ibm.com>
---

Notes:
    v2->v3:
     - [ZD] Implement a better cleanup in finalize, not prepare_delete
    v2: https://lore.kernel.org/qemu-devel/20261130211450.3871691-1-farman@linux.ibm.com/
    v1: https://lore.kernel.org/qemu-devel/20261113134335.2451039-1-farman@linux.ibm.com/

 backends/iommufd.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/backends/iommufd.c b/backends/iommufd.c
index ecf4caee1a8..4cb637ea140 100644
--- a/backends/iommufd.c
+++ b/backends/iommufd.c
@@ -41,7 +41,7 @@ static void iommufd_backend_finalize(Object *obj)
 {
     IOMMUFDBackend *be = IOMMUFD_BACKEND(obj);
 
-    if (be->owned) {
+    if (be->fd >= 0) {
         close(be->fd);
         be->fd = -1;
     }
@@ -72,6 +72,9 @@ static bool iommufd_backend_prepare_delete(UserCreatable *uc, Error **errp)
                    object_get_canonical_path_component(OBJECT(uc)), be->users);
         return false;
     }
+    if (!be->owned) {
+        cpr_delete_fd(iommufd_fd_name(be), 0);
+    }
     return true;
 }
 
-- 
2.53.0


