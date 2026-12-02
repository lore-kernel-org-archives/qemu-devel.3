Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08899606A325
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:45:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=A5uOjs9g
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYmW9-0001L6-6t; Wed, 02 Dec 2026 10:45:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farman@linux.ibm.com>)
 id 1xYmW6-0001H8-C2; Wed, 02 Dec 2026 10:45:10 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farman@linux.ibm.com>)
 id 1xYmW4-0002cy-Je; Wed, 02 Dec 2026 10:45:10 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2EYVCe3308152; Wed, 2 Dec 2026 15:45:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=8sUcXzDKB9laLl5ZN
 7P1x4spi6CQZGEs2d2ga9kaRo8=; b=A5uOjs9gD/uyOAeW/2Uj+1HJTNR4v7S6r
 Pc5Ef0/VOtFCoUocx1y5FWGZ7KEgIEs75wITLXUQX8yami/E16LMopzaPSIPm0iG
 4V1ZdghhEjHyQlPDzzqOS5O9MrEu9RRilzznRGRbexeqC5As95kE+LxcEYS/B3Ar
 qutrUwCMp0T/y6W8w5flY9LxLLKQfLXZMUcN8ac2lC44nyUqcgN5v548guQYCdNc
 kDpVK5RolhiZjcFeVxuZAT5xAt18CmojEKxUBTKxiow5amDE+gvt8LoTmcCmjq+x
 9gCAKKXm986ypTDCFyQi8U3JVWVPFcJBGKFp5cjOtG6DyFWqzxRuA==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmtaj7u-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 15:45:04 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2EYY1J2554408; Wed, 2 Dec 2026 15:45:03 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajsacac-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 15:45:03 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B2Fj29a15729224
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 2 Dec 2026 15:45:02 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A8E8C58043;
 Wed,  2 Dec 2026 15:45:02 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 34FFD5805D;
 Wed,  2 Dec 2026 15:45:02 +0000 (GMT)
Received: from farman-dell-pro-max-16.ibmuc.com (unknown [9.61.151.80])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  2 Dec 2026 15:45:02 +0000 (GMT)
From: Eric Farman <farman@linux.ibm.com>
To: qemu-devel@nongnu.org
Cc: qemu-s390x@nongnu.org, Matthew Rosato <mjrosato@linux.ibm.com>,
 Eric Farman <farman@linux.ibm.com>,
 Zhenzhong Duan <zhenzhong.duan@intel.com>
Subject: [PULL for v11.2 1/1] backends/iommufd: Delete FD during backend
 cleanup
Date: Wed,  2 Dec 2026 10:44:48 -0500
Message-ID: <20261202154448.1590968-2-farman@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202154448.1590968-1-farman@linux.ibm.com>
References: <20261202154448.1590968-1-farman@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: X-3AJsAfNTlkPXQ4RjahziKX7-2bADQR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MiBTYWx0ZWRfX6sjnhGsV4sqO
 M1N4YqW1jlXPxJBP7B76yPWlekwmr2YdRhfOooRHkl5UQpUVYpjvo5vyVBUBynS1l0xmxltnA6y
 24RR0SCM8dk7Eci+T7nRh8EJ+dElsW/R1iSvty/aLTiS5evOozaRjvw9bHap2szItzGUv0GRC8/
 Hd163uNtxfGR3f7roE+PnpwDtoYbdjiAeHpjpIDirj/nVw5uuXXnDIdttAPzxEua+p4yTBRyQCT
 9k2aVqKh3ZMkpnW40+r+i5rClPpDd4co9xMWOwt8VcssfkM7lZDsJcD2pKdgFnrPnzJRmBMdRjj
 rEjiqiLC9GqRGCEmjTDzGR6T8Kcux6eyFn3Zh/hZXzBlM7cArJAOxqbacTC3WUIPNZiCNjfFTcc
 3Ro99MYP97z/ln8AHtlsZhz5ekCm1uHGUZB37+TTNm7WQ+OIBUtqA+65IqS5WDhX1xStqzaUBmr
 RFRQZZU4XPJh94ZapeQ==
X-Proofpoint-GUID: X-3AJsAfNTlkPXQ4RjahziKX7-2bADQR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MiBTYWx0ZWRfX55BI3kSb2ACI
 E8qr2Q7C+xz/BQnksr94pDUp23yOYIBn32/N5j1nM/CU9LmVotF6JpEcEoZrA+L+lg25DUcFQXI
 HQ/VedfAH+OcHhmvibX1AOspVl5XGj8=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b103d00 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8 a=QyXUC8HyAAAA:8
 a=jhFRXeUVnMesTlMrKc8A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020062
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
Link: https://lore.kernel.org/qemu-devel/133cca35-7ff1-4010-9ad9-4b3e32ed3e17@linux.ibm.com/
Reviewed-by: Zhenzhong Duan <zhenzhong.duan@intel.com>
Link: https://lore.kernel.org/qemu-devel/20261201134622.2249501-1-farman@linux.ibm.com
Signed-off-by: Eric Farman <farman@linux.ibm.com>
---
 backends/iommufd.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/backends/iommufd.c b/backends/iommufd.c
index ecf4caee1a..4cb637ea14 100644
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
2.56.1


