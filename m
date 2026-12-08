Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD707606A68F
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 23:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fRxaByEQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C2qxnBo2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb4GL-0000h5-Mz; Tue, 08 Dec 2026 18:06:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb4GJ-0000gf-6V
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 18:06:19 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb4GG-0007dM-Rf
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 18:06:18 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Kjqmp495158
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 23:06:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=M6WxsnBBpQEcsPMICLu2QFPBAnVdX/gibAh
 9VFsflvo=; b=fRxaByEQxbBN1eAYmv6tkDVpzQgUXZ+BQN/kVJqLohhEtjxT6/H
 uL2Ra2o1H7D8BSLIAPRkZR7ERQ1zZo++nJO1knH7vGrnyixC2nDDd1lRqTHd0ENW
 9p/lbptXOhnG7BR1JEH+vW8HRi9uGtvmHT3HKqAZ7CUDepjd/UeJ0KVRoSjOFr3Y
 gwUYQ0aqzTQG6DmXQXcrxXE91aTttFZ5cpM/KCwAmZh15TxmktGzljYaZc/vlixm
 WxAFAVRDlmI9EHnN6Z1Oe/G8eSKs6xdDSKL6xlEVAWEOdZRBjhMSuD+CeqmT9Ysw
 Oa4PHwnFIhfKtTJeo2U3q8fcFK56rsPp8zA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j2f15-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 23:06:14 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b40e7f4fa2so152108a91.2
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 15:06:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796771174; x=1797375974; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=M6WxsnBBpQEcsPMICLu2QFPBAnVdX/gibAh9VFsflvo=;
 b=C2qxnBo21zzkNQcmwHHcmTJHvXTDYrdciK/B9zX2DCjMcjXCipPoSUFZTXy3w8s1d7
 bTJp1feGiCUXVhBUBmUwsALOoA0JHxuuIqmYH35pSjVt1sfIPUkzDwdMCXNWIKHkeq1g
 sXqzsAJW9u+oMT5TWY/cetd7z7Yr5NKwjzLBvebXjEkaAINe/wTMsCw3CFJbNsmai3GY
 Cj+a26wSvPmLIc6CQM4CdwihzDUAeTr7aWMs0nUYxoNHmI1Te3qJUp48SIs6sS+J9wuT
 7A9sWD83IBDOXrb8Mb25fX4Y1PlkWohCzbrA1b1wKy1JmJGuBP1TjqZBnJ9sHUeW2v9Q
 EBXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771174; x=1797375974;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M6WxsnBBpQEcsPMICLu2QFPBAnVdX/gibAh9VFsflvo=;
 b=aOhvn4NZYzbYb9OaNwNp2Yc6MLwhwsZ/7ie/LXOTIVCm0k657d77v2m+VBvEy4ieMl
 JuCGj1bYT1B8dMjPC3wOuLjy7N+sQJx2/d/0OEAuZS7zT5u342ggws0v4dNZX0CSQBdD
 uPad6xobFgvhIJgnHLNM4TH7UQ9r6NTxVN9xIcPBsSN+T1hPzG/4GuXP2hZCK2G/3d00
 EurlKTbeDY4nUHi6QQgjDl3sTQLtip8DRxqEYDhqSvQ2qCw8/fp4jdM5krtEThTlLuym
 6FLREzr+b08EPzuBtCE6UWS8El7MWF6BacaPeM7tgLc5FDTRLOJCQav53W7Ixds2ITin
 RQ3g==
X-Gm-Message-State: AB4q+uFIuWwV60O4D+RVeAMFYsECUElDJVGP+8l4WVZfFJKqppLruSwX
 /6GEg0Uxo3cyzlNkZU2acHqSX20RTsJPsAXPFwZPDTZdvM625BP4baPvmqIIoVyQRA3Bl7VoU/m
 GmEm5f0CwanFsSFQh2pIfwTpXs99J4WC5PXItgTCZTwkOWOTBWJ7nugnG5/loOLI0Pw==
X-Gm-Gg: AZFdTZfEtywAf2RZci35G1SvM0JZ+RKaG15kIIGKqywxNnXDBlvb2s5nGOBrpAju9lN
 D4WGkLKCnIY/1VAMCK7QVMDUgHvlG4CDotqEx3m0h0JuL1uMX/9830H0yML6MwDoTZT8FEBEDDD
 xDCXI5VRokIYXYrHyn8cCVRc7cRiDxF5Qu6SCc3ilocUUa/5qCV704Cmd+vdEEa0/xYwJrPe137
 RZ+6wOpLl/QlWcbnBzm21LiCt4LvISXOuW67s9J5pyMVfCc5mAoxHtOhUG1QssACqBF/zPuwIjM
 zq1WPSWYr75MjJKFib+A9QjflsHyMrNPF1ZPX7Pi/XNwB5qxegejeqWLPVQFOyHdeH1SvGu6bKs
 tD22UdpsvGfhiKRJW7AzO4LRu+yxBrMovO8J2w5tXIsbqR0V7PEFyEnFRtRArAgt4iq1gbz7fEo
 4t8Y1cafVWQTeHZ6M4VhSLGDVxIwfYghq+KkVV
X-Received: by 2002:a17:90b:3ecb:b0:3b3:886d:621 with SMTP id
 98e67ed59e1d1-3b86f38740amr1268130a91.34.1796771173697; 
 Tue, 08 Dec 2026 15:06:13 -0800 (PST)
X-Received: by 2002:a17:90b:3ecb:b0:3b3:886d:621 with SMTP id
 98e67ed59e1d1-3b86f38740amr1268092a91.34.1796771173202; 
 Tue, 08 Dec 2026 15:06:13 -0800 (PST)
Received: from pc.taild8403c.ts.net (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84bde0d4dsm6190161a91.14.2026.12.08.15.06.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:06:12 -0800 (PST)
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
To: qemu-devel@nongnu.org, peter.maydell@linaro.org,
 richard.henderson@linaro.org, pbonzini@redhat.com, stefanha@redhat.com
Cc: pierrick.bouvier@oss.qualcomm.com
Subject: [PULL 0/1] TCG test riscv64 fix (native cc ubuntu 26.04)
Date: Tue,  8 Dec 2026 16:06:02 -0700
Message-ID: <20261208230603.59341-1-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: h21Ukb604RD6QlGREngiA2VqDrq-w-61
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4NSBTYWx0ZWRfX8ELNwzOjySgE
 0M7UwfNCl0P9NVW6zS5I+OUjPKQhG2ODE210kpd4pmSUa8cG3V0JSVKpbagEQf2nqqqtmwUcIiO
 pcWtVLSH5wpUHdbSqq9YZJwS9gbariwbdc8SEClPrgPI0z7dS65asYwpka8vxpjxUS0PEgbg6mU
 vYs6y5TI2pl6AoX7QOa3hhPh4xTbQQSmDQiE4S4nJrDrDv3nbFDblBp+JjulBuebRsMFBP2dxwe
 Lr1zWBkeX9hyHFZAKyer23YMezlHRC4Yok8QHKmkISaJjm1rObqLHF4RQkCP0fulsVlwhmKkvIt
 tZrSiCCPaeKqj33LLx5Fr1i4diHNxpj/Xm2K7Ojfqo3KWQTwDbghf00EXZhMOXUh/ZCdQgn6fkO
 NaAnM63W5efj8JLOXwLBeZno39jLQeBLWIJjIh8Bj4ls/6g0+PN1JlQOTt2CXXG54evV9QVFJd0
 IQZngqsSBTyCGge3VIw==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b188d66 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=p0WdMEafAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=5d2m0V_x8kU6pgJM6AsA:9
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: h21Ukb604RD6QlGREngiA2VqDrq-w-61
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4NSBTYWx0ZWRfX941wIrujJGkL
 5PLSgCgOaxo6wtAJ2YSkAVuAiNyCFQ9ZAi+pWUoa0rIo7ePNy+Dw7fp9Pxvmp6qaq1OG4id8A0a
 5IUMd4luFa2Dwi8cs46CHiPP7wFeXjM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015 priorityscore=1501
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 7223ad1c9ba358d5ead37c5b536061dfe2b3257c:

  Merge tag 'pull-ppc-for-11.2-rc4-20261208' of https://gitlab.com/harshpb/qemu into staging (2026-12-08 07:28:48 -0800)

are available in the Git repository at:

  https://gitlab.com/p-b-o/qemu tags/pbouvier/pr/tcg_tests-20261208

for you to fetch changes up to 5bf8abee3f962a23a012bd4d9d438b4eea138e53:

  tests/tcg/riscv64: use rva23u64 cpu for some tests (2026-12-08 23:05:12 +0000)

----------------------------------------------------------------
Changes:
- [PATCH] tests/tcg/riscv64: use rva23u64 cpu for some tests (Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>)
  Link: https://lore.kernel.org/qemu-devel/20261207163459.2142275-1-pierrick.bouvier@oss.qualcomm.com

----------------------------------------------------------------
Pierrick Bouvier (1):
      tests/tcg/riscv64: use rva23u64 cpu for some tests

 tests/tcg/riscv64/meson.build | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

