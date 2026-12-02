Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F29606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:02:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SDrhy+vf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYqVe-0005MB-SM; Wed, 02 Dec 2026 15:00:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zycai@linux.ibm.com>)
 id 1xYqVS-0005Ju-JE; Wed, 02 Dec 2026 15:00:47 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zycai@linux.ibm.com>)
 id 1xYqVP-0000Ty-S2; Wed, 02 Dec 2026 15:00:46 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2J4hB41314029; Wed, 2 Dec 2026 20:00:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=3jHejet4NVkMWXgON
 I9CJfCUyGi52MRdQUvtdcqKuXU=; b=SDrhy+vfxTqlx6b3rxha376o/xsyj8RMc
 tXZPhOjKZZAMA+9a0+ipaUcP+TDkZDib4fhprz55WVtI+FsD8lQInF/6cpqNHFwK
 xGnBmso+73xLuJF+30QHiMmrxFXnKBb5vpJnnUgmfGN0GAG2aLZ42rYpK//9E4Qh
 AeZKgXm/FEXVASMHeKVdg6a8RfAMDKLPmieM/DcaRhC2HMdzuuSRVpU/80Q5K6sU
 9xUyCZZVIbk4tl1mIQ8YmPV9DazFP5M46H0fpVwaPWYprWLXoR/mrd8zSgImVfSe
 38HAqKC9MXJnqnKhEaycVYtoamQBxxvhoOhHIqnSl6VI99vr/1E5A==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pkube23-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 20:00:40 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2J4ISN2446565; Wed, 2 Dec 2026 20:00:39 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq5gfa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 20:00:39 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B2K0bIV60817918
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 2 Dec 2026 20:00:38 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A61F858043;
 Wed,  2 Dec 2026 20:00:37 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A810158059;
 Wed,  2 Dec 2026 20:00:36 +0000 (GMT)
Received: from fedora-workstation.ibmuc.com (unknown [9.61.19.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  2 Dec 2026 20:00:36 +0000 (GMT)
From: Zhuoying Cai <zycai@linux.ibm.com>
To: qemu-s390x@nongnu.org, qemu-devel@nongnu.org
Cc: jrossi@linux.ibm.com, zycai@linux.ibm.com, borntraeger@linux.ibm.com,
 jdaley@linux.ibm.com, pasic@linux.ibm.com, farman@linux.ibm.com,
 mjrosato@linux.ibm.com, richard.henderson@linaro.org,
 iii@linux.ibm.com, david@kernel.org, cohuck@redhat.com,
 walling@linux.ibm.com, jjherne@linux.ibm.com
Subject: [PATCH v1 2/4] s390/ipl: Track boot certificates used during
 signature verification
Date: Wed,  2 Dec 2026 15:00:26 -0500
Message-ID: <20261202200028.81527-3-zycai@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202200028.81527-1-zycai@linux.ibm.com>
References: <20261202200028.81527-1-zycai@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b1078e8 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=3LCEEFip5ntj6TRCZlkA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfX/LhJ95oxRhvj
 1lqq/AW5UL8MeGt2l01dxoXoiGHvDXqKV58rKgNyZiKOa4UAP/Pc49V4dQmsvePtB+qhMgeqw6T
 ktNIMK1SOhgXD3hHmn6p5eSCAOh02ZaiUONRQYMWlJOU//6wnajH/oluEn9/mBcwnarWYLIqGhj
 gGSSJztiokV28WQUukpFyN4i6AKpnKEeBUdSrDDVRfGQgWWh0lRDmG3GVuULpmwqmWwlbrpYqpn
 e8k249riaQP2cbwCqF4LoMadI4czksQmYqlx2FycU32ZEvhkINYxcuOkIuzw4IIZ0ui9Ds0iNgG
 Y2VP/LSFbHcb3gMDg7i3b79J1mTpZQJX2tYIMYqh6rns19O3N3rx3Zmn4abzT9JTYgB+BSzu/Ed
 qwna3aNDtYNfCNfNczhJxCqYBu60WjiRypb996RT3veo0GeDQWkhpC7HCLn0Mwm6ZWo5hHGyDrs
 dMTzWCIr7BPTidaPkTQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfX+ygY6nU8FP4h
 SvlJF2KS8C4cwWOxYtxac0k+3nHhW2t2Sa8HzrjoQKDWZY5SvW8BK3t2OiVyCFtFQ1laf1VRBdF
 7Poyv/9VY6cGhKiswz83tCGc0RPd/uY=
X-Proofpoint-ORIG-GUID: P4EZKrXHkrlLrpueaEe9M3V2yH9g2Tuo
X-Proofpoint-GUID: P4EZKrXHkrlLrpueaEe9M3V2yH9g2Tuo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1011
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020078
Received-SPF: pass client-ip=148.163.158.5; envelope-from=zycai@linux.ibm.com;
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

Add a 'used' field to S390IPLCertificate, set it when DIAG 508 verifies a
component, and clear it on reset. This allows migration to send only the
certificates actually needed for verification.

Signed-off-by: Zhuoying Cai <zycai@linux.ibm.com>
---
 hw/s390x/cert-store.c | 11 +++++++++++
 hw/s390x/cert-store.h |  2 ++
 hw/s390x/ipl.c        |  3 +++
 target/s390x/diag.c   |  3 +++
 4 files changed, 19 insertions(+)

diff --git a/hw/s390x/cert-store.c b/hw/s390x/cert-store.c
index 1e4a4c8820..d07405b1dd 100644
--- a/hw/s390x/cert-store.c
+++ b/hw/s390x/cert-store.c
@@ -256,3 +256,14 @@ void s390_ipl_create_cert_store(S390IPLCertificateStore *cert_store)
 
     g_ptr_array_free(cert_path_builder, TRUE);
 }
+
+void s390_ipl_cert_store_reset(S390IPLCertificateStore *cert_store)
+{
+    if (!cert_store) {
+        return;
+    }
+
+    for (int i = 0; i < cert_store->count; i++) {
+        cert_store->certs[i].used = false;
+    }
+}
diff --git a/hw/s390x/cert-store.h b/hw/s390x/cert-store.h
index bcd522555b..658bae8a5f 100644
--- a/hw/s390x/cert-store.h
+++ b/hw/s390x/cert-store.h
@@ -23,6 +23,7 @@ struct S390IPLCertificate {
     size_t  size;
     size_t  der_size;
     uint8_t *raw;
+    bool    used;
 };
 typedef struct S390IPLCertificate S390IPLCertificate;
 
@@ -35,5 +36,6 @@ struct S390IPLCertificateStore {
 typedef struct S390IPLCertificateStore S390IPLCertificateStore;
 
 void s390_ipl_create_cert_store(S390IPLCertificateStore *cert_store);
+void s390_ipl_cert_store_reset(S390IPLCertificateStore *cert_store);
 
 #endif
diff --git a/hw/s390x/ipl.c b/hw/s390x/ipl.c
index fe107af84d..5dce0f1270 100644
--- a/hw/s390x/ipl.c
+++ b/hw/s390x/ipl.c
@@ -946,6 +946,9 @@ static void s390_ipl_reset(DeviceState *dev)
         ipl->iplb_valid = false;
         memset(&ipl->iplb, 0, sizeof(IplParameterBlock));
     }
+
+    /* Reset the cert used flag so the next boot cycle can re-evaluate the used set. */
+    s390_ipl_cert_store_reset(&ipl->cert_store);
 }
 
 static void s390_ipl_class_init(ObjectClass *klass, const void *data)
diff --git a/target/s390x/diag.c b/target/s390x/diag.c
index f465a2eed2..7e841a45d6 100644
--- a/target/s390x/diag.c
+++ b/target/s390x/diag.c
@@ -713,6 +713,9 @@ static int handle_diag508_sig_verif(CPUS390XState *env, uint64_t addr)
             svb->cert_store_index = i;
             svb->cert_len = cpu_to_be64(cs->certs[i].der_size);
             s390_ipl_write(env, addr, svb, svb_size);
+
+            /* Track that this cert used to verify a component */
+            cs->certs[i].used = true;
             return DIAG_508_RC_OK;
         }
     }
-- 
2.56.1


