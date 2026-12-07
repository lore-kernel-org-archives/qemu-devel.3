Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5BA606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TrRN8gL9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xe9mdl9W
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaY2r-0002Fp-4q; Mon, 07 Dec 2026 07:42:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaY29-0001qe-C3
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 07:41:34 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaY27-00070R-Tq
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 07:41:33 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7AjTLv3090629
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 12:41:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 fUmGr5TPRtQlkfsQ1auJQLqTxiBr+0PNnEfUMs8znOU=; b=TrRN8gL9YWA0f1BB
 PMd6a4DaoCxiCjWEXq8kKk5Iw76zh+fYLWbGLqbtmGuSK+ZCkyIjq9ykorBZl7Qp
 aiSUmvw3Rk4yyZiJXz8EmWrTgzuqb9HKlExTkeqdXa0WxaIq1HjIKTikqetmcQrK
 nh0kRWjujgGUQB0bIwCHlZRmWBSfQnn9z6dpC++SwWPdSuo6M8wKGrPRwynRLt/p
 gj2cjHROXM85KN8PeSkcYyJar2eszoj9wcsvgYJNKyMXouHCw0q30xmiE6NeoQll
 u4CXDKw0N/+sjVrBa8E/YVLDgjmPu85XxDVD87qlMAMmdqvrLqPDKy+lthT1CzbZ
 l0Md9g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduaygfy5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 12:41:30 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94a37bdbae0so470679385a.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 04:41:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796647290; x=1797252090; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fUmGr5TPRtQlkfsQ1auJQLqTxiBr+0PNnEfUMs8znOU=;
 b=Xe9mdl9W/zmSHSF50j4YHAD2m2y7OgfUj0bwjaR6YtVWWaKIGW75MFeWwSEwPILIz8
 o6s6XBYO2yTQXl+0FrxJIfWI9XwAVG8pOumqxmcVhLbYojb2pxpUF94o8M+Aq9En/axb
 /SiDuAdWc9oOUDuV1/cTUUgk9NweuGzdUuVNuLw7S83e0RqtKfHf9vGq1YKA2rM6yZi4
 lO7BJ8WjI1DcPSlVzHd5JUajTpWGugDI8mN2OqAa2CAQd+881R7AYDMfPRC3uxKSgfJ+
 8129ln77CA88XZz5PFjKC1SPClSdyq9I02FFV/nALVorOuTCctQqrpycyX2ZWFnjTogv
 hSdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796647290; x=1797252090;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fUmGr5TPRtQlkfsQ1auJQLqTxiBr+0PNnEfUMs8znOU=;
 b=AggrAmkcN1x/luqU6ErX8preVYXVsh227/CdYamOC40fj/6g2ekR4yYb4fkG/5oM08
 M2F9F6nFN3KMJbigQtBIaEvtJiQH/mRzF/rf5n0TtNUzrJJLsDSc5q/rJxvQKfLVGg2I
 kcHLH+gfaLxKytCzCwHU/Ib4wW/aaI+EU/ZucosvIE2DHNSBiXRuM0rC0wglsXAe5Gj5
 UAvNCbE6Xk6gLut2bMragNf+DcuF8nObPu64t462gxn6xH43J/KoBsMBQCIxQa+TMXrY
 sS8DhGxHb20xYEyUV6f4yGUBrnEqdipmXEDlQmr1kJxLGEJVCiGTz+YHOSfl3/Q8TKLg
 5lng==
X-Gm-Message-State: APuU4Z/70fuzLtE7iQb+3IiZLoO4QBAtl7PkBpe5w53my6fN2vY6KzFz
 iSlT3J/ERv1EKWrVyTkrZeHIR0wCr443tK0JAbW/Uz5UoTA3puR/t2icr21vKI4fuRatVwCzDnO
 DXgbLgrHclcTMlf9Fi4rBOH8T2OR17sW/7hLZ2p+tJhOJj5dmUx5lbxDZQcK4l0Oxag==
X-Gm-Gg: AZFdTZeBYhzypj03+IvhjlbbeCZ+7zNPo91c39r5XmiPphgiKbyNEbgK+1f0RKjBrV2
 BChBzrmODLPHmwGbGjjOB97uZGMGn/oSzP5gNANjDR2e97C8PqnLxDbPl1dpUc1KfAMNMzKWj+T
 /jdaQJvSMegHTdXLjB1Yap2Uo58ckvN8agYV4Vr9z/itph09kwkMbfj53EC8ddfP0bkPFoYBuT1
 dMZ+OlGAnW1FaW4Nll6aOecTdGyebLYiLC7j8r1a3NLcTn9ieZr2dyMtLr16EJp0e9HRyhirgLj
 +UADvHwnMVQicFD/KtX66PP7JFuyaqu6berhBm3P/jSQQLHw/w3EAlmvnd92Jddrsoaeorl4ymp
 ofMajViPLB5pNzOSUbZ8QCbZbrsJp4M8Ix1BKgqTEHNxAIaKhAVMx8Dgqg66hS5wDjv57bUjgTt
 5gOGBzP6GnZ7gLqw==
X-Received: by 2002:a05:620a:3912:b0:949:816f:cff3 with SMTP id
 af79cd13be357-94a8267f713mr1386885585a.5.1796647290242; 
 Mon, 07 Dec 2026 04:41:30 -0800 (PST)
X-Received: by 2002:a05:620a:3912:b0:949:816f:cff3 with SMTP id
 af79cd13be357-94a8267f713mr1386868785a.5.1796647287101; 
 Mon, 07 Dec 2026 04:41:27 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea285924sm311667875e9.6.2026.12.07.04.41.26
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 04:41:26 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Anton Johansson <anjo@rev.ng>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 6/7] accel/tcg: Hash upper TB flags separately in
 tb_hash_func()
Date: Mon,  7 Dec 2026 13:40:40 +0100
Message-ID: <20261207124042.12364-7-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207124042.12364-1-philmd@oss.qualcomm.com>
References: <20261207124042.12364-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX5wJjQpJn6CjE
 u3w38mn4AFwCoXhS5mWLjmaiQfZE3J0ACNz2sp64zPEQ8+NXChX0CV6jI19ephGJVAtbEEV7QHn
 94f1o4zElKiesyw/JA1tREg4xlkLzszt5UIQDdIXGySorzhevm8HQwwlxxXYR7atXr+UYLP/P8l
 7Vs4ysBFK5FhpiJ3CWpFjRpAIYTtBtS99Pflmu7SCHEddp4XvE9SLrSnLuimlch5TEJ20xya7hd
 GF8TYGvwLPFScpcEOEX+q4gNWaaRKFEAz+EJNk4uqpZEiAgKQHN/7/Rv/O2bB4/CQ97wL5mt6fx
 rzroEsJCwJBxnBVjIHj3iZsVHtkXf/Fs17o6M8aDkTg53eKFmdIggDMZIesYgpigE3rxMQA9/ch
 fN4brKn1FtPzujjfrUiBBrWEOP0UhmQFU+JqqqqCEoZqDkvRd4jy0R0IpIQKrl/Oq+cVkWPb7hR
 3XqBlgf1d/8OZuV0SOg==
X-Proofpoint-GUID: eNZvncvn3sXud5aPq6KsLoucznhS86Ga
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX8Ep/o6GUMB2z
 xJOQNgC5iPDPosa/YvvuU9xQnYPew3fglLqP0EbR4n5cVjp0jdYRewE9LHbXqNp0gVH7L6VP9IZ
 8Orj/42y9d35ZgEhWAZXW0zAfiUpYTE=
X-Proofpoint-ORIG-GUID: eNZvncvn3sXud5aPq6KsLoucznhS86Ga
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16a97a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=JwGwFo6gDhCy2BxELkUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040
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

Folding flags bits 32..63 into the cflags argument lets them alias
CF_COUNT_MASK and other low cflags bits (e.g. riscv ALTFMT vs
CF_COUNT_MASK bit 0). Hash the upper flags in their own xxhash2()
call and XOR it into the result.

tb-hash-bench on an Apple M1 Pro (median, ns per hash):

                 before   after
    latency        12.3    12.9
    throughput      2.9     4.4

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 accel/tcg/tb-hash-func.h | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/accel/tcg/tb-hash-func.h b/accel/tcg/tb-hash-func.h
index 5461b9c1f4f6..69d0b2d2158c 100644
--- a/accel/tcg/tb-hash-func.h
+++ b/accel/tcg/tb-hash-func.h
@@ -13,8 +13,9 @@ static inline
 uint32_t tb_hash_func_xxhash(uint64_t phys_pc, uint64_t pc,
                              uint64_t flags, uint64_t flags2, uint32_t cflags)
 {
-    /* Fold the upper flag bits into the cflags slot. */
-    return qemu_xxhash8(phys_pc, pc, flags2, flags, cflags ^ (flags >> 32));
+    /* Hash the upper flag bits separately, so they do not alias cflags. */
+    return qemu_xxhash8(phys_pc, pc, flags2, flags, cflags)
+           ^ qemu_xxhash2(flags >> 32);
 }
 
 #endif
-- 
2.55.0


