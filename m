Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA01606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jvcWDnKW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MGO297/n
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb03q-0001Ot-CX; Tue, 08 Dec 2026 13:37:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb03f-0001AA-85
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:36:59 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb03d-0007tu-IT
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:36:59 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8I72cM2429499
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 18:36:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 89xpekPv+peSj0W0EOC3JJdAlSC8/tJiCcibrkv3QJo=; b=jvcWDnKWdhqnzP3d
 5qCWo+JJibVrl/b6QDbvoAtnfdetu2xhGe8SgDotWsK3RNb5++fBhhHwKKeRqEmQ
 MLbzJ8lKwb9v201UVDrJAo0M/Ms+Lairm/Y0zJ7aqyooDa3yP2I15F3U2BRey5O6
 Hjtj9cHaDqphFQWnYqjlGSLHXKFmawgngNoIBrBAvoBQxi9jDslTei+pD/wxH9FM
 WV26yTSdpk3Bg9FRUqeHhG0wIDsDuBziOwSk/hdC4zzsd+LscDC6RInShR1Io4pZ
 /yelC3urCVlCSqaunOte0jhOJ8DWmbGFaPi3Mnlpi6ZhrZC1zg98BKlYUKhYrO3v
 pQ76og==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com
 [209.85.222.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fmefk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 18:36:55 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id
 a1e0cc1a2514c-99c47fe8cacso34971241.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 10:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796755015; x=1797359815; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=89xpekPv+peSj0W0EOC3JJdAlSC8/tJiCcibrkv3QJo=;
 b=MGO297/n0TyCUpvLScFhnwGLlZ2zf6YbMO44BVPPoa2JrwuICDF99DeNKNR3WUmddc
 D0UsGDd7rLadPiWiPtH1SVEY70dzOgm91hwdgMUL48gBAvuqCrwy4WI7tZ/fSR3Jlj1r
 az5tJ+w6b/ZvKG5z7VKLU9ekZSny7HMd3X4sqvuC6DkOHz476NhqicCap3RXBhbDf7eP
 yM9jYbS5Wj++BS9oMTLHGfCz7EOGIR8zsseaeM5Ao8eWvfco/PYk+fj7HXADz5u7gzaP
 pPJhPMQhKYC+IhKxGnf+lnTpuDr2YH0yr3wml4ipr5PoatM3IAKbC0tIhgsya6v3sTPw
 wEjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796755015; x=1797359815;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=89xpekPv+peSj0W0EOC3JJdAlSC8/tJiCcibrkv3QJo=;
 b=NKuOJyME9o2neN4iowpr5OgN9wMCFsJNTm51yHcBZv2Qh0WSbbU2/08Qdruiph40F/
 Y3f4JD0Gq+lgRLb5vd0LQReNIelq4kvauaTvt5y42Bw+JsSGMMB+o/IsOGCG9RNpUHR2
 lGVH0Jz4s5RaF5fhZY6e9aaMDSmqyEKEQTETaKEosnG450K5TWSeBsJpeLZ8BXZYOLe9
 gLMHsEqjaD6CCqhah/jEKDK6ymMkSaTMCl2/0N5bmNMd5DB5au1XmLepT+VvJSZ7aO0O
 4x7mTNy8mlb0iW6GHhXwv/w0xvU76tW0Opq8dMGWGB59xNt4ix2AXHHgsoypEAcaGm5U
 1oDQ==
X-Gm-Message-State: AB4q+uEi3g7YkqTcV9jcsMcL+Urw8OV4CaVU3Z1QPGhnIuD7MDiIa4tB
 mzglyIv9S/26afkgV5yyhN5x02OwQJ0jELiaeGOOwrdAu/y31qWHEcglhnb1IQoK+bnb946QJQh
 EKAJcOq3hTytYC8lQlGrdVwLT+IIpP37tzbDGuBd5XsDpUqaVAk7DFbXK+DrU6c2N2U2Y
X-Gm-Gg: AZFdTZeZtuwt00WcRbFwNRhrx7EBK7jyYHSG2GRoSTsUWOazZO0+RsBjRkpteb+37Nr
 9ZdInmerJ9Z1Nwhra+XhMKKnx46WdKCSSa41755nK48U25Zd8vt4OQGDw7ilSi048r6XHocmerv
 kOfJJBhiac9qlIzn6aBlTcssVl+XuvC+le2zlFVkzRvW79q+HeFvj+uEHsybgeoKSXN3+RZUtqS
 zCcb1A3q2Usafh9QDjJC/21BijEL0qbycNgJc0C5nvl37Vwb0FwNvzFrUvHFSHVq7mYe56mNJy8
 prX2LZpijHOjM4JzvHKcnK/MVjfR8Ypk2kSzOPu8TkozgvOp0RtcJKwo6FLePdZ25p4c6bAUkrc
 NSJM2UWeyMy+WbFMevrZVh0k7p97nKvIGBXbNrsK28W0NqI1E4/Pb7ArEY+IA7zDDhO/Pv6tPch
 iz3YfB5O+aQzf/sQ==
X-Received: by 2002:a05:6102:a256:b0:7db:f6c:c550 with SMTP id
 ada2fe7eead31-7db48fed5a2mr8502137.30.1796755014591; 
 Tue, 08 Dec 2026 10:36:54 -0800 (PST)
X-Received: by 2002:a05:6102:a256:b0:7db:f6c:c550 with SMTP id
 ada2fe7eead31-7db48fed5a2mr8489137.30.1796755014073; 
 Tue, 08 Dec 2026 10:36:54 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e023ca73ffsm785436f8f.7.2026.12.08.10.36.53
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 10:36:53 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Subject: [PULL 7/9] target/i386: report hyper-v crash info for KVM guests
Date: Tue,  8 Dec 2026 19:36:01 +0100
Message-ID: <20261208183603.93556-8-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208183603.93556-1-philmd@oss.qualcomm.com>
References: <20261208183603.93556-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: RrfyGp9_sAffR3-VbLGidxUnet4Y4Lqe
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b184e47 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=20KFwNOVAAAA:8 a=EUspDBNiAAAA:8 a=eaNdZXHOpQeib1OMoWoA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfX2aeV891hZLQ4
 MOCxojT2Wc5msw4AmVH/tUhNeGBCFTL3PyinLmWDA5vsLEk/VhwEeQVOnjbrIc407SMpI7aQGL4
 5ZicfUUHNZ1rg8C3JqVhNm3eLY+t418=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfXx4tYm77/GQmV
 pXbO0zPEOvSh1c2TYNt2N1qIlY9SLi9KEhrAocRimJ2r/xiW7+pAzAnE3o0fg65KbehsXb94Cks
 rvM9B8qfRRBSBRGhxlOs+uQQ13obaKAnK8RCDDMVE0kcugNJdJIGTGs2gycVn0hcm8v59vAUCWo
 4X100yaYwF2TguwBrWIztbSecnaklBccgOiKcUiy+KQ4EvWv1GnlXjP2b5rpfPH1v1SbCjfxOmJ
 8bAO2DFDQSLE/HyU4DbThEkqznibvX/ETC7zOFdteu8B9g8KMvU2R5m/RFpwEmzz/KzM7rwS23e
 NfCvIk2Ad9/u6bGiuYYCe/qIcczEFr1PYDbURKF9XCUJ9A2/oUaNX3/tJ273xSZnFjPAOmnKN0I
 V9IIUivPEi1mEaIFMMPc89IcNG5XagGuzz5sGKVwiRGts4LLgmnYp2SAGeEALRGkHvvvQtAoLWi
 89ubPtSKFKkJySyUlAQ==
X-Proofpoint-ORIG-GUID: RrfyGp9_sAffR3-VbLGidxUnet4Y4Lqe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080067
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

From: Marc-André Lureau <marcandre.lureau@redhat.com>

Commit 56d89db2cfd8 made the hyper-v block part of the else branch of
the SEV check. It is therfore only reached when KVM is disabled, so KVM
guests always report GUEST_PANICKED without the crash MSR details.

Fixes: 56d89db2cfd8 ("target/i386: convert SEV-ES termination requests to guest panic events")
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
Message-ID: <20261201140155.3589109-2-marcandre.lureau@redhat.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 target/i386/cpu-system.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/target/i386/cpu-system.c b/target/i386/cpu-system.c
index c03cece7bd89..216734bbb3a5 100644
--- a/target/i386/cpu-system.c
+++ b/target/i386/cpu-system.c
@@ -292,10 +292,10 @@ GuestPanicInformation *x86_cpu_get_crash_info(CPUState *cs)
                 warn_report("Hypervisor did not provide any data for SEV-ES termination");
             }
         }
-    } else
+    }
 #endif
 
-    if (hyperv_feat_enabled(cpu, HYPERV_FEAT_CRASH)) {
+    if (!panic_info && hyperv_feat_enabled(cpu, HYPERV_FEAT_CRASH)) {
         panic_info = g_new0(GuestPanicInformation, 1);
 
         panic_info->type = GUEST_PANIC_INFORMATION_TYPE_HYPER_V;
-- 
2.55.0


