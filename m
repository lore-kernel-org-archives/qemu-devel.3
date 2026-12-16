Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A67606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LNgjmOwX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=APZnmteq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyFB-0003Ze-0e; Wed, 16 Dec 2026 18:17:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyEp-0003QW-5q
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:16:52 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyEm-00014K-Oe
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:16:46 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6ioI3166630
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:16:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=lsNuOGFrrVeBSyPd00rRodCKiviGFOkYny8
 qOu1Hd7A=; b=LNgjmOwXx8aYePYsjh+c77F+1Qi88ogyY0U4dWd/QQblk2AdV/9
 vzwTqWbtdZQHNuJIiahb+hJbz2hIzGsIiNsj8zOqS5Z3TcmSiYypESMvmdmItZiX
 QnlwQUKRnv4j3u/2SWZkG1IBri92uAlIWJQA58Lwr6r8ernpBwhvT+8dtA2ngZhD
 7nmuFExj5yNzFXTK3btZkGNWt86zkOw9ThKcBE9V3BdesKnq6WkNK+dZifSHDX5p
 x6JeXcZEf8mR3vOc1yZO5mriEUfbRt7TnIIqrPYx3NBA2kYpIlEo15/BWKgt4f1T
 6j51IMXsFVwFS8osKuJLN+3kGDHf5UHcmlA==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn0t9s-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:16:42 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b608b74904so95814c88.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797463002; x=1798067802; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=lsNuOGFrrVeBSyPd00rRodCKiviGFOkYny8qOu1Hd7A=;
 b=APZnmteqgj1Kk0gD92TC/9WxiRnjEnZK1EBCfA1oxrPyFAIAXjl1MOcEpfxluP5dKT
 CUx0+tRbFqq+rBwdki0AUMeQLUw6UghFshw87TY9Ht/aNxX93qIe5BM0hVkv59BKELDi
 Rgq5WN1tMLxWCSaW1a+IJ4RJ5qVpfHzQZdkNHxMf0RvylTs8dOmbUTfT+gIchezwlXmV
 cGTPp27RkWQk4mQicg3IVpTkY2iP06LxK3DKjmdM5YAVntauezvtqEidTqfJKYbacAz+
 LrDeUxb5n/2W0sw+4hO0M+32WHftRJSw00OwxaJ9bbD0vcHi0p1qeI6hlNNasiBJMgti
 NbJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797463002; x=1798067802;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lsNuOGFrrVeBSyPd00rRodCKiviGFOkYny8qOu1Hd7A=;
 b=UO2bG16LCOhD4EtTGeMn88RraI3PZITqqSiBMnAnB6xUTizmUYeGGOazCnCDffVF6h
 O8VKrfIa/qZZlkl+Qs67Gz3Eb6VmsBXzo7kItXrXhCx18erkjeNvXwIRg9kB3+O5+52I
 VCuRKtQbIW6Y46nGbkiRFEYmiOgnDjHIO5OQXco5qdyGWYm6fRABXDVY7NG4lGK8YCQz
 AB01Zi8ng9dX05JJuEyk05jpPKPusTjYiH7H5lthcVbBOnKqucKu6VIJhj1E0KOJR43M
 93KqAt+KLpCb+fZm7lTqbdFYzFxXbX4SVPoHVSN9VSC7+il2ISQIuzH5zbGZjTKyWkvK
 6kXQ==
X-Gm-Message-State: AB4q+uFX0kSsvJee7OjQqbEFvE+dcNI23dzqej+BHOOlqXvYH65hvKTg
 BP0VYauztxhdToInpPA2Grg8lLKbvybMQAyC8SYsI/rM9l4TgdxIgyrL4E0ckRHtSWS8K4OtOXq
 nhSNPvjC+7U2FuvPqlq5TcXckW6Sm/aPzNf/YK1tDUGurcB7qpNu5jDbQVZfXZZ0NTA==
X-Gm-Gg: AZFdTZd7DjiJ7n6kYSbklZ562s1ncje2z22yP0WPoGpxfrXJxkj7JBzqu9SIQjDcaGu
 cMfljccryKtbZrFwam+sJukClgl/q/Qm68hqeElzKMQUf2rZNzxuzfCR6kX1HXi2PRKUgWTBDn/
 OUCHvCTauvRUoEsL1b+mbaHm9kvIIrNZUefDIjIEsokaYRWqDOW/1PXWr41mrrxXm5y1te1Zemv
 qvHUSjXDXRT8cw2AKj+DU+vz/lJfX8qhTpVsgTAjQytPIHA8HTHma53JlWrO0Yjc22Iej2Bt4Hw
 pwsuahoj9G5GkoH7cm7o3Q3oWsmySrFpvPveev13bSosDDirvcs7wInVIOLm/Y075NQzyVhKgBG
 AHQzIlRPHINIXQWggNfpS62VRRK6qXBdM1bsD87WE2Usyhm9CARZxGOLnI5sl6WKFZVPF4Z9jEA
 7sSJGJQbJb7QaANWl9S4BXFW53H+Ji/+8y1Qpwq5brWKzr
X-Received: by 2002:a05:7300:320f:b0:386:a3fe:44de with SMTP id
 5a478bee46e88-38a577e5ad4mr4609238eec.28.1797463001909; 
 Wed, 16 Dec 2026 15:16:41 -0800 (PST)
X-Received: by 2002:a05:7300:320f:b0:386:a3fe:44de with SMTP id
 5a478bee46e88-38a577e5ad4mr4609210eec.28.1797463001349; 
 Wed, 16 Dec 2026 15:16:41 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a619ea61esm6056965eec.2.2026.12.16.15.16.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:16:40 -0800 (PST)
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
To: qemu-devel@nongnu.org, peter.maydell@linaro.org,
 richard.henderson@linaro.org, pbonzini@redhat.com, stefanha@redhat.com
Cc: pierrick.bouvier@oss.qualcomm.com
Subject: [PULL 0/1] tcg plugins 20261216
Date: Wed, 16 Dec 2026 16:16:25 -0700
Message-ID: <20261216231626.87519-1-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: qkmdE9QPNcjUNMscrpSZLigUX1laDsa4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX50I1lugILvVC
 ucfZVzefrX9A5nNvs7Brta4fC9E7fX5V6NVW6vh8hXBOlgRfLNMWBxTjiwBsVeEQpmc+Vq4IUAF
 8+OlrY+LZa7nr+xPlfTq4rhSRrR1pKkoKidGzFWhr9Ritw5oK4+INHbd7PpvETuZXVQvDFdMWX9
 GUdnsjiuadKA4dKdanCd8k32iPs9FVgtmCADpeFyCbsP9PesUzH+SJq8prJGVG55UyIpR2QZEpZ
 uxE5w8bh6sp5H+szTWCwCZfKCqLu725oNk2VOctf5SQ0A7u9qhNUUNxa5HERYGdcYOd3sfY+Lgb
 0dYn++T7FwDu4PgKLc4hKotjgcy6NSwSInKw4fiPK45v0oEK4zAFYzH9gPnFdAvVM5NpxK6vEno
 K2YfIPKrIXIpe51n+SOtqpczzQliLKlz/6T1gDxAe/hSYoYWbCn6PYat5TjqxeTv2WhwazgaM6L
 T13IxccepTXeXZt3YLQ==
X-Proofpoint-GUID: qkmdE9QPNcjUNMscrpSZLigUX1laDsa4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXzlkZb+7jdsYN
 aFe3U9JiYvH926lNFGcg2igU+KvAvxYWe6zZrAV4KB0MhAVA3m+HCJcjqCjJzA3u9ZMsCPQjK/4
 QLlo8XV7fZSWJvCtaI0zExJk2Csktvk=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b231bda cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=NEAV23lmAAAA:8
 a=p0WdMEafAAAA:8 a=VwQbUJbxAAAA:8 a=bY1NNMy9G-yPw5guA_IA:9
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit e2374801a0d8201897006c43ff05173d44308fd8:

  Merge tag 'pull-aspeed-20261216' of https://github.com/legoater/qemu into staging (2026-12-17 02:42:40 +1100)

are available in the Git repository at:

  https://gitlab.com/p-b-o/qemu tags/pbouvier/pr/plugins-20261216

for you to fetch changes up to dda031ae484267ad5ac9a6eb23aff7633f586095:

  tests/tcg/plugins: fix dangling key and free records in insn plugin (2026-12-16 16:15:33 -0700)

----------------------------------------------------------------
Changes:
- [PATCH v3] tests/tcg/plugins: fix dangling key and free records in (Guangshuo Li <liguangshuo@mail.sdu.edu.cn>)
  Link: https://lore.kernel.org/qemu-devel/20261215070818.2156413-1-liguangshuo@mail.sdu.edu.cn

----------------------------------------------------------------
Guangshuo Li (1):
      tests/tcg/plugins: fix dangling key and free records in insn plugin

 tests/tcg/plugins/insn.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

