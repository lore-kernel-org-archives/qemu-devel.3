Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A51606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiu3uurW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQShHoui
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb02u-00007q-IH; Tue, 08 Dec 2026 13:36:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb02s-00007g-1d
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:36:10 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb02p-0003aK-Uy
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:36:09 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8I7c8i1463970
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 18:36:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=o2lxAXeR3K1uEHGfEm67zd
 aCCYBT4xQjfngDjlWEgjc=; b=oiu3uurW/hmwwP1+4WzArgX55925WXSl7JIpOc
 h9+GoJsvmp6Rq6R5Qukt/0LyhBhEC2SOC0NJPptgpdWCRsaCQlrRNrAG4Zxps6wU
 9BG514i/YZTsI0WIr0khFTb138CN3ZBUOTUZLGbatAZ2zSWsz5pfcl+a5tbNEOXx
 zsPbuVitvrV8/X+KKYo7RdqPytVEukW6T9cqGPNsYhPXwzzZT2UQ867xUmlVyKsp
 RGzpw4a4WDztV2E08o6rBFajSz9iGFohAS9Msq1k/itGDnJ9Ua/cSVKHf8IAzbMg
 t3SR2hdoFaP3Xj5NfO0dDlmQXrMWXDd5csomYhMsbnxbeo6A==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee892gau-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 18:36:06 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94a92c98adcso19968985a.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 10:36:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796754966; x=1797359766; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=o2lxAXeR3K1uEHGfEm67zdaCCYBT4xQjfngDjlWEgjc=;
 b=HQShHouiNgVnVdfsluAhlEYiJsBj8//gWs6HsNXRpaKLYwb9sEulOmOPTkDjucr8qQ
 K8C5BkPmDswzR8z5qXNOCjf5TcU6oIKvFGnXzufwi96ESBGXgB0yGR7EHdwSmtSqu0ki
 euRjmGeKBC922mH/uaFr5WeEcDo8Qr44VSw3mZAun2m+syfv07zlBIncx2qI5HqxqunH
 ZTINgYvKH0vVXkQBZIFr5wY57+Sjb59YHCxPNFLkZcf7hfXn/7WJcesMqeOEmYKIOL/J
 j+J4W1RTm2ESxJOictW5HuPXR7HoJj91Y3EIpAvp7nqfaWb5VSAfU6sINmlzvqg0XAk4
 PscA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796754966; x=1797359766;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=o2lxAXeR3K1uEHGfEm67zdaCCYBT4xQjfngDjlWEgjc=;
 b=ILrzSYbos233lPM1/d8L0ZSfZK8FAAbBrA4arWMUo1MUKUc/Vv+IZldvR7rxPW6yIw
 XAaN32eqyNul2H703bSuAN9AHjb0JzgRbR2z6QjKx++z7M8BCiDsElKWd9cWDibZwnth
 LgEmNKQUi9hvaYeiqSsihEe4XWgMxdkz92YB3fkL/p3jbswWo3Or80a/6pJXWiFW8Vej
 ohvyq7LysBkqELYpWAYKjPusbY74fjpaBH0rMpF5WolfweijXEreMYxFWLypuUG1HvDO
 0ChYnCWkgD00uGE2OUr1HeRdKv9ICc4ynNIvzKq2LTe+hFYp1inpLlKVmB/N+/9G6oCl
 FKLw==
X-Gm-Message-State: APuU4Z988U7GTYuwhr+J0V4QN/piMoorNpfpgVa9ffGi30O9m9c2sx9V
 aKMjfxjz2mBVBQo4bnUJwHdllEZ00iTFsdfTlASe4A1ZKjr/jUYygVR9PziYY7AcoyvWPLpJRuI
 OZMH7HgiUVCzYtBAnT7TmPaBdVJ8HOvBbvFHklDy1QPW7OwVFafJRVHa49K9Y0gJ/vmBN
X-Gm-Gg: AZFdTZenMww7+F4ITWwuawNyfvx2p9WMYKuAtZ8lJD3Xk6GfIUznOe1JCqZVsKEEAqh
 eQAycufed9ORnd4OnbZAPamc1NPVJNV2t+BTZv9ePAD6F0mwKLLpwpJTW/Jf+Cu2ZqsMFhjpTwV
 5UxugooJNRPhkdoCfGzGUgmzfILABvcBIccMEFwPi4CPps+t1bZURZbRlcR80Tqf55bN8V9P8HP
 lhwx5y98ZcLcXEXL/LPgkt6aG8zvcelYkuCpQCkEPctIALyGXySiuLXP0k9urdRyi4qPUAfz6Ob
 RWuHRH0E60ZahMOnTLKkZe4aYyABzto+YSsC2dGLh9bOYkd+RQ3COsWuTEkHkuVcAhqcX3R3ORx
 C0SLbaPUedQ9KxO1530c4LokuyGyT5Hgk9gZ1DZ99bvril1GoJWhZPhiYtBbDwqG1yjl7tY30+R
 xebb3Icbm8C3p+kw==
X-Received: by 2002:a05:620a:20d5:b0:94a:c17c:ccb9 with SMTP id
 af79cd13be357-94ac17cccebmr151889285a.13.1796754965783; 
 Tue, 08 Dec 2026 10:36:05 -0800 (PST)
X-Received: by 2002:a05:620a:20d5:b0:94a:c17c:ccb9 with SMTP id
 af79cd13be357-94ac17cccebmr151884685a.13.1796754965058; 
 Tue, 08 Dec 2026 10:36:05 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c3adf7sm98285925e9.9.2026.12.08.10.36.04
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 10:36:04 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Subject: [PULL 0/9] Misc HW patches for 2026-12-08
Date: Tue,  8 Dec 2026 19:35:54 +0100
Message-ID: <20261208183603.93556-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: htSdvEf1w9Bhux_xin6W4L5NG3Gdhdux
X-Proofpoint-ORIG-GUID: htSdvEf1w9Bhux_xin6W4L5NG3Gdhdux
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfX+srGsFqlHhnk
 TwcA8Ah5vUFYkiNnTOOCYhlw4e0F+UXQs5mJ50inVf191Tpcxk8hYJOp8vdGX65nofPUb/hfJNs
 HOSEN4iKPq39Py0WD2M77OcMp026/293ist2loWHnoiQt423pzgCvtyVM/mIOXa7GR2norZuSQ0
 2EQnZRYpYHXCgfxWUQcocMZmoWMxegUGSu2O8riBaRMaozFeKikE7CwdGB35SABksJ4Wf8DU+o9
 LZHbbcc35e2VJaB748Z/Qh56cRQRq+6OUzT5g4sV8xE5CCUzZbp6kNowmgFjJAlJhQb0UGJCxPj
 OnDulhK6EVq9Tk1i3dwtC8lGzf/k1jtUmfNnOJcAArhYovbRN1uDkVVKkZzOklyMuUxcwAJJtAU
 lwZuzTAmxRctBq2D/IniQE0zuW4j6W3H4maPLY5w4jC5RNWOkT3LvOIDo4PUVqeMVVwaNHwy0TW
 LzC/8qMbigGL7jEpK2g==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b184e16 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=p0WdMEafAAAA:8 a=NEAV23lmAAAA:8 a=szaLvrJQSLmIPtfmTvUA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfX2bvVOsIrq0i0
 awOlZLpvooHVKFaGf5ybRQyzGnl3M9vL22uYNPnCbw5DeI36LwK5WM5X3MmjAi6cMvfPln3OeFg
 ss+1rXDo2Y3ZcL4ZN209ravfcEp9WGU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080067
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

  https://github.com/philmd/qemu.git tags/hw-misc-20261208

for you to fetch changes up to 2f19344d0343ef5cf51285829b153ceff5188ea5:

  net: Don't assert when net_socket_send() hits EWOULDBLOCK (2026-12-08 19:33:48 +0100)

----------------------------------------------------------------
Misc fixes for 11.2
----------------------------------------------------------------

Andrew Nguyen (1):
  hw/net: at least one TX queue and RX queue

Chaitanya Dhere (1):
  hw/misc/i2c-echo: Fix quick smbus transfer

Connor Kite (1):
  hw/virtio/vhost-shadow-virtqueue: clear ndescs after use

Manos Pitsidianakis (1):
  virtio-console: skip NUL terminator in port name

Marc-André Lureau (1):
  target/i386: report hyper-v crash info for KVM guests

Nayeon Kim (1):
  hw/ufs: Complete rejected query requests with OCS SUCCESS

Peter Maydell (1):
  net: Don't assert when net_socket_send() hits EWOULDBLOCK

Philippe Mathieu-Daudé (1):
  net: Handle QIO_CHANNEL_ERR_BLOCK in net_stream_data_send()

Shubham Antil (1):
  hw/usb: reject a transfer whose direction contradicts its endpoint

 hw/char/virtio-serial-bus.c                   |  3 +-
 hw/misc/i2c-echo.c                            | 10 +++++--
 hw/net/vmxnet3.c                              | 29 +++++++++++++------
 hw/ufs/ufs.c                                  |  3 --
 hw/usb/core.c                                 | 15 ++++++++++
 hw/virtio/vhost-shadow-virtqueue.c            |  4 ++-
 net/socket.c                                  |  4 ++-
 net/stream_data.c                             |  8 ++---
 target/i386/cpu-system.c                      |  4 +--
 tests/qtest/ufs-test.c                        | 26 ++++++++---------
 .../arm/test_aspeed_ast2600_buildroot.py      |  6 ++++
 11 files changed, 73 insertions(+), 39 deletions(-)

-- 
2.55.0


