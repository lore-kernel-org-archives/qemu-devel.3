Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C73606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EdE/zoiH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaZYR-0003pp-Iz; Mon, 07 Dec 2026 09:18:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jrossi@linux.ibm.com>)
 id 1xaZYN-0003pL-7q; Mon, 07 Dec 2026 09:18:55 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jrossi@linux.ibm.com>)
 id 1xaZYL-0006Go-7e; Mon, 07 Dec 2026 09:18:54 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7AUOBB266352; Mon, 7 Dec 2026 14:18:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=pp1; bh=7ydU5eh/acsWGGnRgonhetdU4f+dvXQgdskFzFjxX
 lo=; b=EdE/zoiHmOfduSg4IonedboUQeZHqmAIdpoW4R2OSq/Qqd67uXzIx0cJx
 P/dQz38wEH+vloVjieykklyWjyVE3G1tFmeVO0AIkYUFbAnedEyypKD0VNjkEstK
 7J0lnx2DT5Y/DgQ9KFdMAOpwpSRULEbfqQq63MzQgkr0ik4MlzFRRxZODcjUnuwN
 J2zl6GH3/VhLhNJIZoO8Xkb79t1RQ5O5mF9J69wpLnCOIEVhrf7Y+7xctagJvMHj
 8IGUt0MPo1PMhH8GJ2Awm0HOo7rZtJSh3J2cSIVH+u9ZcKGl5wIbNc0s+Q60AlCY
 DWXCM75JKD0Fo6eojpdjkXH0ReyGA==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qh8av-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 14:18:45 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7AYImX3471722; Mon, 7 Dec 2026 14:18:44 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh5g81-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 14:18:44 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B7EIhA013894282
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 7 Dec 2026 14:18:43 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 371715805D;
 Mon,  7 Dec 2026 14:18:43 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A219858058;
 Mon,  7 Dec 2026 14:18:42 +0000 (GMT)
Received: from t15.damusercontent.com (unknown [9.61.87.126])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon,  7 Dec 2026 14:18:42 +0000 (GMT)
From: jrossi@linux.ibm.com
To: qemu-devel@nongnu.org, qemu-s390x@nongnu.org, cohuck@redhat.com,
 mjrosato@linux.ibm.com
Cc: farman@linux.ibm.com, jrossi@linux.ibm.com, zycai@linux.ibm.com,
 jdaley@linux.ibm.com
Subject: [PATCH 1/1] pc-bios/s390-ccw: Print message if maximum boot attempts
 reached but devices remain
Date: Mon,  7 Dec 2026 09:18:40 -0500
Message-ID: <20261207141840.3112671-1-jrossi@linux.ibm.com>
X-Mailer: git-send-email 2.43.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: DcYy9Si91P1avbLOAcNmD1b5t8B80vsS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0NSBTYWx0ZWRfX9WKeMLJCMOC7
 G755Bwt8yV5rInVsBHJIn++ju+6okSGVpUco8NRGSR8KFbwCAONfYKH8yJzGYvA3ac/Zos9Sa2v
 lr5BchcjdPIlG7dq7j4Ca+Y1WUeyPUocROjX+pCDCiktm0F3VcdMdMaXU/FIc6adr0v5Dc8UUrl
 7x4ekzKsvR838NdF5UTVA+0HPuEeArJP7nECp4aCZCqSOt2DF3esvRIVLuCASoTk/Rt/r8NaN+6
 jtE++HM30DQuf8nOaduL0E8Vmnar7qDtsT6Pry+6W14rbxsXu1xjipEYYNdiFeAUNlT8yMlH3O9
 jWkgO2xR88rfgmIyF9iKRBqjVvwLLUh+aKnfoMs6Pphin54TkH67br+qpntG3JS0YeOgXHjvYOA
 jIGkmtUbWr1Z5q0LzE1uCQ1VY9RRTFGsfu+xHDnNS6BSlQJ/1AlynjdqvYhI9syLeyp/OcmoOsN
 6iXeJLLa1hKXtmtUSAg==
X-Proofpoint-ORIG-GUID: DcYy9Si91P1avbLOAcNmD1b5t8B80vsS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0NSBTYWx0ZWRfX6quw1Lzw1+dh
 AaB4r7OLO8igQWHdRyfkby8HH109I4LvYD/m7pWakcd8wzaBowXR1ndluBX8GhgcL+6jUkwVNp4
 Sj4bwc1WoGAJp+mOnGFjFXfn12c+k4s=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b16c045 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=RcZcV9mye2sjddrSwlsA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070045
Received-SPF: pass client-ip=148.163.156.1; envelope-from=jrossi@linux.ibm.com;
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jared Rossi <jrossi@linux.ibm.com>

On s390x, a maximum of 8 boot devices are tried before unconditionally
aborting the IPL, but there is no indication that this is the expected
behavior at error time.

Add a message clarifying that any device with boot order greater than 8 is
ignored if all previous devices failed to IPL.

Signed-off-by: Jared Rossi <jrossi@linux.ibm.com>
---
 hw/s390x/ipl.c              | 2 ++
 include/hw/s390x/ipl/qipl.h | 3 +++
 pc-bios/s390-ccw/main.c     | 5 +++++
 3 files changed, 10 insertions(+)

diff --git a/hw/s390x/ipl.c b/hw/s390x/ipl.c
index fe107af84d..33f4be1b7b 100644
--- a/hw/s390x/ipl.c
+++ b/hw/s390x/ipl.c
@@ -709,6 +709,7 @@ static bool s390_init_all_iplbs(S390IPLState *ipl)
     }
 
     if (iplb_num > MAX_BOOT_DEVS) {
+        ipl->qipl.qipl_flags |= QIPL_FLAG_WARN_TRUNC;
         warn_report("Excess boot devices defined! %d boot devices found, "
                     "but only the first %d will be considered.",
                     iplb_num, MAX_BOOT_DEVS);
@@ -932,6 +933,7 @@ void s390_ipl_prepare_cpu(S390CPU *cpu)
             }
         } else {
             ipl->qipl.chain_len = 0;
+            ipl->qipl.qipl_flags &= ~QIPL_FLAG_WARN_TRUNC;
         }
     }
     s390_ipl_set_boot_menu(ipl);
diff --git a/include/hw/s390x/ipl/qipl.h b/include/hw/s390x/ipl/qipl.h
index e733c6ce31..c77609f69b 100644
--- a/include/hw/s390x/ipl/qipl.h
+++ b/include/hw/s390x/ipl/qipl.h
@@ -18,6 +18,9 @@
 #define QIPL_FLAG_BM_OPTS_CMD   0x80
 #define QIPL_FLAG_BM_OPTS_ZIPL  0x40
 
+/* Info flags */
+#define QIPL_FLAG_WARN_TRUNC    0x20 /* set if boot target list truncated */
+
 #define QIPL_ADDRESS  0xcc
 #define LOADPARM_LEN    8
 #define NO_LOADPARM "\0\0\0\0\0\0\0\0"
diff --git a/pc-bios/s390-ccw/main.c b/pc-bios/s390-ccw/main.c
index b06d67c563..a469a81088 100644
--- a/pc-bios/s390-ccw/main.c
+++ b/pc-bios/s390-ccw/main.c
@@ -439,6 +439,11 @@ void main(void)
         have_iplb = load_next_iplb();
     }
 
+    if (qipl.qipl_flags & QIPL_FLAG_WARN_TRUNC) {
+        printf("\nMaximum %d boot attempts failed, aborting without trying "
+               "remaining devices\n", MAX_BOOT_DEVS);
+    }
+
     panic("No suitable device for IPL. Halting...");
 
 }
-- 
2.56.0


