Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88B3606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bYWjSPqG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ax25/hx2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYs77-0001yJ-T3; Wed, 02 Dec 2026 16:43:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYs75-0001y0-Jo
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:43:43 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYs73-0004Ye-KA
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:43:43 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2LGsrU1854410
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 21:43:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=axOBry8T2MU7V6hpkAT9HU
 2QeCUcQPJdscDB47PMSS8=; b=bYWjSPqGC02ies9+ZxW9jnFr+a8lR2hDXwtAeX
 D3O1Sm7kD2O5jzATl6ut5NzUI/R1Tfz4gac4EHSqibyFJ8v+d/wccUo7MHoCdVNf
 XqcP5DRY2wZ0gJw3BiTEEvww9qjIKDVSHSD0+4gJzmX5hCAzsmvW4vaurs37W0LT
 3Xj0qPFlLnJOGQdlR3hOwkFJtWT6HsqY3Mwg57TkEcBHZ6Jbkz7A3YQOAVeABKh5
 0GoDPp4NKusWcv+aAwREW+4qi27G9/mbVfHMWzWjRvC36hzUq5o+izTijvu3I0Bn
 TfFMqh54dqNZ3ci06BhE46m00Sho8+XD+fivnCnuorSNt+tw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjth54-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:43:40 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f2c0e6653so1302946985a.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 13:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796247819; x=1796852619; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=axOBry8T2MU7V6hpkAT9HU2QeCUcQPJdscDB47PMSS8=;
 b=Ax25/hx2r/FilQxznOs8RGVJScMdnDF91acMAwPnvfqppD5phPaujyBnSkG0dzOJoX
 A9O5FnjMbctJUluC9nfE2LuaX6DY9Qeqgd00cQmxGApEdr2/bnGtLbsR83SfVpgK5e1d
 fqLzZmtJ37klyfBIEXsQL203gCA2dZ8RxNnc+RBOdzW49ypeMK5rhQkj5GR3nuz2TWal
 aYIiBm5wa7Orx52YYAFujnRhBII+czJ1H/wJzt1bWWEhjtYzqOg5P7QUODaHiXFd36NR
 pyC/pV7yXQSiDDxIFg6WzuL8SPezK7nS6KWE354GvjWNy3iZQLyHc0mWqb7msYjUYIRb
 65lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796247819; x=1796852619;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=axOBry8T2MU7V6hpkAT9HU2QeCUcQPJdscDB47PMSS8=;
 b=KNIf5yGIMd+coA/yI9cZfAnLmsSJLttHPi9cSp1qJeCYHhlXuVG9mgRRFp+pd/ju14
 0+oR23KXfBsr+iijeg9n7YAvbfwybGQF5c9D+iBd6IrGNYR5hF37TBtFLA6Fs89mcfdr
 HatsB7mgiZQ6R1yR9nAohds/C+GSRmGqDRAQccsB/rTu8WEdrxvQJyrJ9WMYMwsECm3O
 Oyc4dFVRUOj8mg5dSuZe2w3kLAqBhvZjx87bRBEhvdtwpPGlfhrIFs4/fkX2JGshOll3
 562rYCUPV/j6fW+I6ogGBJef+Sm03HSvDuZBWfLomimmBbxFS1U45y2OPQeUNl+4D2m8
 labw==
X-Gm-Message-State: APuU4Z+pAY+TlBjF6wwqdcDgrfqw8MIsnTwL9bqFT7oAW4xK6KfLxruG
 8JxcO0zMeRCr911UFQp6IxpVfS36Kv+jh25LOM5C5NMZDpq9arBBdFAjknRcPXGwA7sEgMoC9gw
 bydmDQfOMfaU2ZSzl4bXINWngl27hx6JSd5ajLoYQnMrvlcRS1tgmmdxJBxeY+TQgaw==
X-Gm-Gg: AZFdTZeE/HddITrwzw9BPk/W1oKdkxRTNEWQgYwBOXIM+97xz6Wa4oLAsXN/8M1dXRE
 4F33j7QlQ9PUlCjQ6rBtb4S2wCXQGe9dj2QrzC0pXum9P3AUZQ7bnf6B1dSD46cFwXGYs7QAVeI
 9JYdPNG0nu2AoxfIKnqwLnw8DIyUp+Rerz2zV2lKAcXyERmLE//TKSKaBX7cJX7VzCujRDKp4eM
 R8Du9bzIJR6FvaG5oKM/PHN+/2FjTWDg1GfSchJYDJ30KP4NbzISGUoved2lhMbiEW1l+JM3R6M
 iWaKeILYeCs72V7RimArREveIqzD47ptOezI3JyILydPda39anrChvzKDEnbMToVgM+/OdtBD+J
 b8LLox3daon364PauqEuvISYK245k+BgDPLSAH7B1iiSjAFRpgKkcR4pT4rDyyD4JMghFWhgZ68
 ZgNBFATd85iZvuSQ==
X-Received: by 2002:a05:620a:700e:b0:93b:db80:e0cf with SMTP id
 af79cd13be357-949bab5101emr7303908085a.60.1796247818973; 
 Wed, 02 Dec 2026 13:43:38 -0800 (PST)
X-Received: by 2002:a05:620a:700e:b0:93b:db80:e0cf with SMTP id
 af79cd13be357-949bab5101emr7303902785a.60.1796247818397; 
 Wed, 02 Dec 2026 13:43:38 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00a30absm17675835e9.10.2026.12.02.13.43.37
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 02 Dec 2026 13:43:37 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH RISU] configure: Support native OpenBSD builds
Date: Wed,  2 Dec 2026 22:43:36 +0100
Message-ID: <20261202214336.43803-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: gl2Ss7kSAMTFBsVD-FN-IgZum5ZYlmmI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NiBTYWx0ZWRfX0799IZ/QQgnC
 P2fQ2zlFivn/mAmHheA3jstvdWgD3733FEKVqlT6iLJO4fFV3dN18bXl61pn8WM/+PL9ga9E4ik
 FUR5Rg5HgqcCMoR9EKs4u2lw+Zox9P0=
X-Proofpoint-GUID: gl2Ss7kSAMTFBsVD-FN-IgZum5ZYlmmI
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b10910c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=nfGybhbrp1LkpoG6K8IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NiBTYWx0ZWRfX440u1zMieYZO
 FJpXZ/IAvRrvmaqa5wC0Aays3l0OzFkNG75kQ7Cwk9o7s9TPM/prDjZJrwfWd6ClCoOFbGB8FRI
 kh2F5QnNWZtI4/dBcdJbpn2BQ/6bH7vPZTDQIuIs1f+hQe+ltbSuKKsWQHGUAbuBWkSR1VvCC6M
 rHYVqXBOeiVWK6WC4xRunx7Mci2vOMB9Ps5yhq0g8ZRLNSBjfjgZbJrGafTHKm74RRTRW8q5519
 28oqhIZ0Voz2ZQ0hMXu2Cqng+7GmIfGLhG1DnQpk9mpyIPM/q6uJj1nU6ivnZad/MUwSzmma/tX
 R+sjlL4x4Na1UQZJ1d8i0kgLKVcHD+2lhEaTksZyYRp81VcDoyZg7tdL/Nj6u7BzhLTAivJ42f/
 tSorvkHiS+/7hfkhPsDvC/FNbUTDrsnF1v2WD2RlqmhBLqU23dU6IOZDMnvyf3xs9+L+1/+mi3U
 7eej7CElYpnZz0CbskQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020086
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

OpenBSD has no gcc, use cc. Also do not run 'ln -sf Makefile .' in an
in-tree build: BSD ln replaces the Makefile by a symlink to itself.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 configure | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/configure b/configure
index 39275a2..ec351f0 100755
--- a/configure
+++ b/configure
@@ -171,6 +171,10 @@ for opt do
   esac
 done
 
+# OpenBSD has no gcc, its native compiler is cc (clang)
+if test "x${CROSS_PREFIX}" = "x" && test "$(uname -s)" = "OpenBSD"; then
+    CC="${CC-cc}"
+fi
 CC="${CC-${CROSS_PREFIX}gcc}"
 AS="${AS-${CROSS_PREFIX}as}"
 LD="${LD-${CROSS_PREFIX}ld}"
@@ -183,7 +187,8 @@ fi
 
 # Are we in a separate build tree? If so, link the Makefile
 # so that 'make' works.
-if test ! -e Makefile || test -s Makefile; then
+# (not in-tree: BSD "ln -sf" would turn the Makefile into a loop)
+if test "${SRCDIR}" != "$(pwd)"; then
     echo "linking Makefile..."
     BUILD_INC="-I $(pwd)"
     ln -sf "${SRCDIR}/Makefile" .
-- 
2.55.0


