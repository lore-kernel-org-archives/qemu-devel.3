Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFB3606A68E
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 23:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HnWgRy6i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cuBK2JiN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb4GL-0000h9-UF; Tue, 08 Dec 2026 18:06:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb4GJ-0000ge-3X
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 18:06:19 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb4GG-0007dO-TP
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 18:06:18 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8KkDFs1909545
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 23:06:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=nN9q3HvF4KH
 GV5KfEf/vYBByjMKdJAA22ysxPtQURIk=; b=HnWgRy6is+itCnojF2Zc6GhGWQa
 /AzCoJR4AC0sLClb1Hnhrgmh0vS3dulGS8PHRZXmCVrJWl7KIZenT8tPkV1Ivr7T
 7KiHu5fmSDBJr5Z5P8UYou8so7qzsg1u9rgj6rtQ+5M+N0dUUVHnR/Kwn+JHpt6t
 IjjVkr6tikFii3kHe9kbOBXEHmCJB4v5Vkpl9zvB4UgOxfmRtFAFqNAimIgHfRaO
 1xqZNpIcUeB4AvvDN493t+dANEFoF0yHLhqOf6/p5hcPAGG0RJim262UT1JylIRT
 piiTz3Trr779mFes0mn5q4fMvTrs3nJ2LiVfIT0hF1Ueopdi6Z+sx2lUOnw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf20m93-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 23:06:15 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b85db0745eso279175a91.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 15:06:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796771174; x=1797375974; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nN9q3HvF4KHGV5KfEf/vYBByjMKdJAA22ysxPtQURIk=;
 b=cuBK2JiNfDSVlleMFEJj+DvnYemtsoGpYOi70scE2CW+IBwklf2vNCbBDvu0jel15r
 zZ9+HNlJkPC6bUCUkPpyaRiCiHi+GcBLLxFY6ocquBwZNi4gfMWtTxIZV0HMFNNXDNN0
 xNcqi5qo3Mic/YxtyarJLk5bMw+1yTjTRQbJSNlwveKxrXYQWhebxwQhMtHo0tAreH5n
 ycgICIyP4akYsB1/C0M+mH1LnoIGwCgy4CbCqZYSsYDM8lXN0TcNTPeQgjgk5w+U89cp
 WOkUPLTN8H6JxahjU3fgdpZtKIoXRLzORWLbebk79qirSAnWJMJlgbW6OSnzOsm9M7Nu
 8NNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771174; x=1797375974;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nN9q3HvF4KHGV5KfEf/vYBByjMKdJAA22ysxPtQURIk=;
 b=kxKM5k8WE15nKvWNfkQUazdG02Jv6Iqz4jGCOkkmAaE2vl+Yi70IKa9KP84qiZ1Vxx
 E/IttTszmg8Grl63J9HHHAaHjaR2MN2TgjSK838DCz9h7XX1gxL7ACdnF9EyplRB2Z1W
 ORf4csihzkA5rnABxPJ+eUWTyEnav+wgqvjgrsBkeAUFW4pPoHwI/vtPdIUuvI30m+Hr
 yhfrHWXLRGSUtDsNnNlTRJn7OTbdeY0z6IYcfuDbN9a3rxhtNVKsnhOeC1tbEBvH2oAZ
 K2IEUBVbL1ZDbaE5CjPnEIs6u44Qth0vwNNlM5Dug5Nzr1hYaeVfD3FuMjXvYZyMq9+E
 0rBw==
X-Gm-Message-State: AB4q+uGYlHI5MeaaMt/Bs3TvAbbNE8O61E+8h0qfZPev+9FqLDRg4jsD
 L5/mQko1KHmSxx3rDjrdDcuhCHZq48KYXByHinQ2h9qb5pg6g2YIA2XdznAue0Ysd+0bOuk2tMw
 V+7KHQ3uE/G7zGrdLbvSK92vSxkyKykBpqtArPjVc9ZxQ0g620cipZHINP44OTUufLg==
X-Gm-Gg: AZFdTZf/4bh3CdLuKY0T13s0uyuHPEQsxuwczIAeVzsTixCsRgCdZoSEGLTs9j/coQn
 1v6GZnUrP2sXHCdAOqS4jQvQwX495MxOvq1ME4RmKE3aO5NypAo7F3LySghh/6dKK4Y0EsKMpec
 aJYJKyvT1WD3oddD4wUIOjDJHjKe+6XbsMLRg1bsXozFtNTIPI8qBscwNIBNcLrRG5kv8IFKUAs
 TZHPiWM/9SXuhQF9KJfNYCr4OyoQW6qEMpNuEjzj+7E75G5mhwRXMKF8GMf0BOL/UhE6pQ05Ecf
 L3fDY3shZR0GSzGuIuDBnC/rGECQyb5Oxtjo+5Qq7/OjveCd1Ilri3mMvikj3jp0yP7WWrXLgYU
 9L1lnbVUcbnSQjLa7sulDdX77/ge9uUWnDUM2Ev2bBzc/7EDnwdC9rEJaTbLNVWoccHXMTUstcN
 OpNQwCA+gFO22zoy5YZO3FyIHHcPp32pjp9WPT
X-Received: by 2002:a17:90b:3952:b0:3a0:d82b:237b with SMTP id
 98e67ed59e1d1-3b86f3717bamr746468a91.25.1796771174448; 
 Tue, 08 Dec 2026 15:06:14 -0800 (PST)
X-Received: by 2002:a17:90b:3952:b0:3a0:d82b:237b with SMTP id
 98e67ed59e1d1-3b86f3717bamr746450a91.25.1796771173946; 
 Tue, 08 Dec 2026 15:06:13 -0800 (PST)
Received: from pc.taild8403c.ts.net (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84bde0d4dsm6190161a91.14.2026.12.08.15.06.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:06:13 -0800 (PST)
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
To: qemu-devel@nongnu.org, peter.maydell@linaro.org,
 richard.henderson@linaro.org, pbonzini@redhat.com, stefanha@redhat.com
Cc: pierrick.bouvier@oss.qualcomm.com
Subject: [PULL 1/1] tests/tcg/riscv64: use rva23u64 cpu for some tests
Date: Tue,  8 Dec 2026 16:06:03 -0700
Message-ID: <20261208230603.59341-2-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208230603.59341-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261208230603.59341-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: FjT8m6SD7Q-_SwoiDK0nmLw44Ee3KhEQ
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b188d67 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=p0WdMEafAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=gwETH62DH7IIq0ieRusA:9
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: FjT8m6SD7Q-_SwoiDK0nmLw44Ee3KhEQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4NSBTYWx0ZWRfXxyx/JqF28Brp
 TMkdBojyR8zS4qMCJV4wUnCJt5orGPXhSX6SwnaGRguYiOGZZZLx6xc6/r1ECutml/UgYgm+krr
 gg126Xmep+Bk9gEST/8g5YavngLpN7kOtvnzu0VrP9SSqktP1uCXjoReipqwHL7VpNx3EbDDDnZ
 NAxcgd3BIxjLQKzFCnKUVFHHbmpZywoI0clNNdZzodcv8YW12m6Rp0iffLxWNZ0CmApe9ubg5wc
 Nm5xrvOwleS2DYtzvjIkFAwCDP4JmopC2smzNCVi6AtBm4FKXN0y+0zcmw4wU9kexUD3L8GosGJ
 DDBvnMVkJ2nPsaF2qz1gGODUJ0lnaArNz6ITn4uB2+jhL6fZ7+ZzOC6U/2cRDKvtZozOmKNPj7x
 QvPexWTI9kObmWnWOuxvkYVIaKiXtDtyIAkQaUwHDMLz7nmseTCg8wQU/SZp8LU10TAYjlgyQ2p
 PXWFxAI42bD61lqnXJw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4NSBTYWx0ZWRfX2me8dk6xmE8j
 EZdBWq2hkFG99Rx/50o/Okpzd/qitw+Fji+T2wH+NRCAOxgfUdgOBLZWUeI9Mvu6x5SJOawg/uY
 H1JoGxFYDC42x4rOif2g/CogPWfQuQE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080085
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Recent riscv64 toolchains, like gcc 15.2 from Ubuntu 26.04 or Debian
testing, ship a libc targeting RVA23. Tests statically linked against
it are killed by SIGILL when they run on a plain rv64 cpu, which lacks
some of the RVA23 extensions.

Use the rva23u64 cpu instead.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4473
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4474
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Link: https://lore.kernel.org/qemu-devel/20261207163459.2142275-1-pierrick.bouvier@oss.qualcomm.com
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 tests/tcg/riscv64/meson.build | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tests/tcg/riscv64/meson.build b/tests/tcg/riscv64/meson.build
index 0766f4e3ff0..68157aceec5 100644
--- a/tests/tcg/riscv64/meson.build
+++ b/tests/tcg/riscv64/meson.build
@@ -7,11 +7,11 @@ tests += tcg_tests['multiarch-linux-user']['tests']
 
 tests += {
   'noexec.c': {},
-  'test-aes.c': {'qemu_args': ['-cpu', 'rv64,zk=on']},
+  'test-aes.c': {'qemu_args': ['-cpu', 'rva23u64,zk=on']},
   'test-div.c': {},
   'test-fcvtmod.c': {
     'cflags': ['-march=rv64imafdc'],
-    'qemu_args': ['-cpu', 'rv64,d=true,zfa=true'],
+    'qemu_args': ['-cpu', 'rva23u64'],
   },
   'test-noc.S': {
     'cflags': ['-nostdlib'],
-- 
2.53.0


