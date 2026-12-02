Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D2C606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:01:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TeHdSLx3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYqVf-0005N3-SF; Wed, 02 Dec 2026 15:00:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zycai@linux.ibm.com>)
 id 1xYqVS-0005Jt-J7; Wed, 02 Dec 2026 15:00:47 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zycai@linux.ibm.com>)
 id 1xYqVQ-0000Tu-Io; Wed, 02 Dec 2026 15:00:46 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2J57i83878975; Wed, 2 Dec 2026 20:00:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=4ubRrLnfk9YacMe7f
 qV+oF9z1tbaJef2u3VdMCjooQ0=; b=TeHdSLx3gazro2Qf6q5jgY3ls897bhHkS
 1oajA7vsQ5KoIuItkIepFiCraltGP8NfQtKSLKAqm0JohQ+Ord2d48BQZlZ0fEpb
 /8Q86zcK/bcknpkV2uJZXTJt827z5kQekCEui7YqL/cjGQsu8OuvCa5k8+SNMfpL
 pc3ShN+4/qCYo24dH0Xpv/kZRVtKYO6ZQQLRC30o/5RLyLtQEdccC2bhgcYCipkr
 uKFQdYKZ+JgvIE2J7vx+GBudwRxMSDFPHKORRqKQss0jotl3mNSB/VL20yX6V+az
 ePinkWCXowwUBQJGUNF931wBPnL+yZjbnp/k3SxYNFDCVXONVpm6Q==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmtbph8-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 20:00:38 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2J4I4d2859128; Wed, 2 Dec 2026 20:00:38 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajsb8uq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 20:00:38 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B2K0avw18219584
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 2 Dec 2026 20:00:36 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8E8BD58043;
 Wed,  2 Dec 2026 20:00:36 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9D8DA58055;
 Wed,  2 Dec 2026 20:00:34 +0000 (GMT)
Received: from fedora-workstation.ibmuc.com (unknown [9.61.19.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  2 Dec 2026 20:00:34 +0000 (GMT)
From: Zhuoying Cai <zycai@linux.ibm.com>
To: qemu-s390x@nongnu.org, qemu-devel@nongnu.org
Cc: jrossi@linux.ibm.com, zycai@linux.ibm.com, borntraeger@linux.ibm.com,
 jdaley@linux.ibm.com, pasic@linux.ibm.com, farman@linux.ibm.com,
 mjrosato@linux.ibm.com, richard.henderson@linaro.org,
 iii@linux.ibm.com, david@kernel.org, cohuck@redhat.com,
 walling@linux.ibm.com, jjherne@linux.ibm.com
Subject: [PATCH v1 1/4] s390/ipl: Compute and store SHA256 fingerprint per
 boot certificate
Date: Wed,  2 Dec 2026 15:00:25 -0500
Message-ID: <20261202200028.81527-2-zycai@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202200028.81527-1-zycai@linux.ibm.com>
References: <20261202200028.81527-1-zycai@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 9TbhcUToD3pgyJG_5NhI0Z8DFMzXhd9r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfX7qnQSjFcyyDU
 QFhO1qxfulovF5ITvH/sy5LOS5nUfYRIHs4zX0UgODrcBLfK+Wb3empzbMueWMeVSs/kUW6SeQr
 5MsE2UB2lq+DSWk+hwJZSH6pi5k5igxrNDoxbCGBk4G3ODjtzVFaHo+zpU3NET00+1IOHz2Trhi
 iNTDTGQR6lZYied39StYatiNokpCp8SwT2bAW9jVxywAKEL/AHzIhIsJjHA/Q5lzY8PDH9Ak5b1
 uz3+6ycxAmtOYaRElkiKO6o8Q//hbWpmaImIuxuSkDbtmB1CWlzjjzgUndg5bkKNSrOwW6S8coG
 hHH0S2egaogJTVJ8PRomzybcD+ibK1cBKYAxoDEkpuljZMphHa2VO91WGKzIFu0imtVHhZpoSx/
 ASD88BDM0gpYvU3iETsZehnqVxNVT2BkabJbvOI8Eqm+4bFsouG8GY6oKy/VqMcYNAenVXl2OBv
 GQAXDa7fa9doGf4MDVQ==
X-Proofpoint-GUID: 9TbhcUToD3pgyJG_5NhI0Z8DFMzXhd9r
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfX0phc6pCJ3fTn
 sBzBGVXDgAlSpUYiusOsOUXu48DUgfCfATiKQXwLX5VXsGNm1bIv60whwwRLA0aZLXaaFPOOxJ1
 mkcfDRtRXwSzuhecgxkIpQxMib3m8k8=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b1078e7 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=Lvsl7FoPjaHyT11ZHDQA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1011 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020078
Received-SPF: pass client-ip=148.163.156.1; envelope-from=zycai@linux.ibm.com;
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

Add a fingerprint[] field to S390IPLCertificate and populate it during
certificate store initialization. This provides a stable certificate
identifier for upcoming migration validation.

Signed-off-by: Zhuoying Cai <zycai@linux.ibm.com>
---
 hw/s390x/cert-store.c | 14 ++++++++++++++
 hw/s390x/cert-store.h |  1 +
 2 files changed, 15 insertions(+)

diff --git a/hw/s390x/cert-store.c b/hw/s390x/cert-store.c
index c086e75f75..1e4a4c8820 100644
--- a/hw/s390x/cert-store.c
+++ b/hw/s390x/cert-store.c
@@ -28,6 +28,7 @@ static S390IPLCertificate *init_cert(char *path, Error **errp)
 {
     int rc;
     size_t size;
+    size_t fp_len;
     size_t der_len;
     char name[CERT_NAME_MAX_LEN];
     g_autofree char *buf = NULL;
@@ -52,6 +53,19 @@ static S390IPLCertificate *init_cert(char *path, Error **errp)
     }
 
     cert = g_new0(S390IPLCertificate, 1);
+
+    fp_len = QCRYPTO_HASH_DIGEST_LEN_SHA256;
+    rc = qcrypto_get_x509_cert_fingerprint((uint8_t *)buf, size,
+                                           QCRYPTO_HASH_ALGO_SHA256,
+                                           cert->fingerprint, &fp_len,
+                                           &local_err);
+    if (rc != 0) {
+        error_propagate_prepend(errp, local_err,
+                                "Failed to get fingerprint for %s: ", path);
+        g_free(cert);
+        return NULL;
+    }
+
     cert->size = size;
     /*
      * Store DER length only - reused for size calculation.
diff --git a/hw/s390x/cert-store.h b/hw/s390x/cert-store.h
index 6f5ee63177..bcd522555b 100644
--- a/hw/s390x/cert-store.h
+++ b/hw/s390x/cert-store.h
@@ -19,6 +19,7 @@
 
 struct S390IPLCertificate {
     uint8_t name[CERT_NAME_MAX_LEN];
+    uint8_t fingerprint[QCRYPTO_HASH_DIGEST_LEN_SHA256];
     size_t  size;
     size_t  der_size;
     uint8_t *raw;
-- 
2.56.1


