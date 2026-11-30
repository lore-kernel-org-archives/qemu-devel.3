Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF4C606A32C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RpYR3yBj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X0fg6ogG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY67b-0002Vb-LI; Mon, 30 Nov 2026 13:29:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xY67K-0002Ln-74
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:28:46 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xY67I-0006MU-4s
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:28:45 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUHmepI2972544
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 18:28:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=8+A5CBNAMwbU1dp+SUTg6z
 Dci7mrp9xqpvMtoPRI94Q=; b=RpYR3yBjG0RU6h0PPEO2/RruO9cD6s4gyynG9K
 bfRKkFNnZEKXjHC9Vaxor7kZgFQui7ZqFbePi73gMdREFAVJBD3Fr+a153pPxmCY
 b73FnCUTmful8LeyZO3Cyc0empzRgdGqCqVEjFi1V3uI//savdrSGDq7zNujreP1
 GEN9naRoXsRkF+yWi2Q6KR5f59mcWRXZymDtwEEiKQh5axjUv01WfUkyLxlne69O
 DnKSmORZwGUV5XXl9O44iLUPcXggZNXhfov082ltOKdwlAIvwFkAixJCi16BZtH/
 IvRAvrPy470ixJw06ikYsed9Uj+JxB/k2M9jet7Hnku+ArzQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793j1d5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 18:28:39 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1383723dfddso10825888c88.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 10:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796063318; x=1796668118; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8+A5CBNAMwbU1dp+SUTg6zDci7mrp9xqpvMtoPRI94Q=;
 b=X0fg6ogGfoXYPEqkWvQk8lcR4vCBH6e4cxO5h7FvSPyBYiBax/V9pE6LbH4p+bcNOQ
 HlBJHaTYkbZ6SFh/lFohQzjTRjfKFDOjrF8X6FnqsA3ffoouVOj4otSeFYKtoSgTCtcr
 xapavUV2BOTjS5CLahBlsG0gGsn2Y1C2XjA5QRJO68Zq8uDmPXyO5De8uJjrf0nbyTN2
 Xnh2AWrFFpWTtxVSYa7XdFG1WDkvZfcjAWO9iS6XiLfx7gJ4KMELZOuEvweUmELkvtSP
 5RxSoKsXcZMU1mmDlux58q6v1f5LTvGKTW70y0ufF+BnCceKtph5H/AWrOfOtzqKRy0V
 8sDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796063318; x=1796668118;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8+A5CBNAMwbU1dp+SUTg6zDci7mrp9xqpvMtoPRI94Q=;
 b=HvgLwXItTeYKVry54D5SUNMpfI26czDOyiMkOVZE1Q/SD64FgAJn8b4jMP1bJYiB5A
 H6D5zrOfgs8aCfxfkaV/XfeBzk98XzUPpIhjn6PK0LwBfMA5TJnXbsaN8qBYj5XsuaHN
 FYKrE2Imsgtt+sAZYPNimFGRsdeYaGeBFTP/SH/5opNQXb1GasScoIy7teGeVVcQGLHZ
 09CzI8ha3HVw8fzIaBT5ay2kvLSVb+wKLBO7LrwLEQux0WUs/RVXyruSDms/HnDUan7i
 AQSmGkhNKC4yrpI7v+QhNCJVU4cT8UIQEWUC8S081ru3aOj8Wnks2breFM16OBj5Xh1e
 JjuA==
X-Gm-Message-State: APuU4Z/gJIdgp1TM7aJS0xXEmhcWMBzzfYyCHcbbnXtWPQtE28CnDNtv
 I5EZIhrOyLrxfFnXXUfyP5yjaqA2c5XENsnqzHDGZznvnGLuoBZm3vc3oOBzOkiWwG5x1dxO910
 Ei2GYJ+gpplMgFChIDcBPgGSdF7bifFFVsLyhsy+hI7trR5CDbMWW4cz5OElnj1BrMQ==
X-Gm-Gg: AZFdTZeIROYAgLWYTRwugTgr/t+tAXLnpTb0ifsph8wHE2uJZ9xHMOqvjn1iSdgwJIH
 eF4g+CIzr4gfj5MBRuMzksiUph7CaBEE8ZXRf1KHvlEaS1boLkDwBUUUp3hXhqF/uPQq9kUqUTA
 nXZEbZOnP5a1Si2Rw4kKI+SYJyxe4jl6pGaHdJ/qz0IoiQl2ayp4Ylu4sOKyQ+TOqHtutgvzzGw
 RrefQoR1P5IZf/ezN8LFKzELEjIBUBw0lOserudOjkPFn0PgoJOW5VJg4UbLJY0qKA1USHdP0oV
 2YgRheJ1AlF+xfd8O4y2CVau1wfAqNGWA9xSGGW4+Cc+HEY6SkyZRFdbHVl2r3O7aGiDUC8YBVt
 Sp4UP9AwMkXgJTpnKkLiE2ym7H+5UTmloVL/glgLwOuYIYCYZPawEm2wDEvCGSGVLFAg59a7zHC
 eaOR4wzZcIxaaLQFig1KBP
X-Received: by 2002:a05:7022:3c14:b0:16f:c9db:c5af with SMTP id
 a92af1059eb24-1b5568a16c2mr28409460c88.11.1796063318029; 
 Mon, 30 Nov 2026 10:28:38 -0800 (PST)
X-Received: by 2002:a05:7022:3c14:b0:16f:c9db:c5af with SMTP id
 a92af1059eb24-1b5568a16c2mr28409445c88.11.1796063317409; 
 Mon, 30 Nov 2026 10:28:37 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55684c85fsm121343818c88.14.2026.11.30.10.28.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:28:36 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com
Subject: [PULL 0/7] hex queue
Date: Mon, 30 Nov 2026 10:28:27 -0800
Message-Id: <20261130182834.3899244-1-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfXxH6SZTwmrHeY
 jyZD5ybEOLtK0kwl1G+MbmsnixIEv7JMztnpbJzi76Si6CUtXwNba0bZwDxd7pToi+THrUmllKe
 vJDLiSAzz/RR6LUdQrg+hc99gnYn5+U=
X-Proofpoint-ORIG-GUID: 5emrQIgW8Wk1RPDv2WR_sVO_4ehMFyvI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfX5QwbWu0Zm2td
 mcZeBwV28hizrbTkGL2/z67tSGLlfF6/tgu35yhRibGqCS1Mu4MlVIZehVZHeZuE1XPfBJqf1Sa
 ba7QWFbjO07P1/pWUsMW8PidMDJlFQF0qjvrK1k7mlaTJ7dSbspc03GuidnPXh66tylghTEj/MG
 2l8ApJN+urWLDoDhDpUAqrOcdRv6hnAJXsgdpO37mY8/27zsgkmdYvnJmXqIGL58wnWH3q1RMtP
 jXoFh8SZChpZDgcKiHMHROi7ifpDe1ud31rchEGOpYu1hzMgqjz4vBEg0g1jgg7fcQpDWZU1qqo
 KNkcrH7MKS6xNXMJvINf+u87TNft05nnvHhe+Dd/h8ybnR/hRO1k9VRJQkF2leLsoj19bzFwBJW
 L0Sp7/PD1J51vjXgtndDSDp1DOuuXNMg20N5sSTS0uU0nHG4qoZoYjCbCuHvgPxO7F4upJIzrmo
 s2QkF2NLPyKdNSZpdmw==
X-Proofpoint-GUID: 5emrQIgW8Wk1RPDv2WR_sVO_4ehMFyvI
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0dc057 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=p0WdMEafAAAA:8 a=NEAV23lmAAAA:8 a=FnAk3XUo_WR7SZTVLAUA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300073
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGZvbGxvd2luZyBjaGFuZ2VzIHNpbmNlIGNvbW1pdCA5Y2RhNTk3YTFhMzkwM2QwOTBlOGU1
NWUyM2Y1YjhhODU5ZGE4OGFiOgoKICBNZXJnZSB0YWcgJ3Bib3V2aWVyL3ByL2ZpeGVzXzExLjIt
MjAyNjExMjcnIG9mIGh0dHBzOi8vZ2l0bGFiLmNvbS9wLWItby9xZW11IGludG8gc3RhZ2luZyAo
MjAyNi0xMS0yOSAxMzo0MjozNiAtMDgwMCkKCmFyZSBhdmFpbGFibGUgaW4gdGhlIEdpdCByZXBv
c2l0b3J5IGF0OgoKICBodHRwczovL2dpdGh1Yi5jb20vcXVhbGNvbW0vcWVtdSB0YWdzL3B1bGwt
aGV4LTIwMjYxMTMwCgpmb3IgeW91IHRvIGZldGNoIGNoYW5nZXMgdXAgdG8gMjNmOTMzMzNjZDBh
OWM4MmY5ZDFlMGQ5MjBhOWIxOTQ0MjZmZDhkODoKCiAgaHcvaGV4YWdvbjogaG9ub3IgY29uZmln
dXJlZCBSQU0gYmFja2VuZHMgKDIwMjYtMTEtMjkgMjA6NTk6MjQgLTA4MDApCgotLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tCmhl
eGFnb246IGZpeCBwYWdlLWNyb3NzIEVMUiwgcDAtMy9jNCwgZnAgZXhjcAoKLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQpCcmlh
biBDYWluICg1KToKICAgICAgdGFyZ2V0L2hleGFnb246IGZpeCBnZXRfZXhlX21vZGUgYXNzZXJ0
aW9uIGluIGhleGFnb25fc3RvcF90aHJlYWQKICAgICAgdGFyZ2V0L2hleGFnb246IGRlbGl2ZXIg
ZmxvYXRpbmcgcG9pbnQgZXhjZXB0aW9ucyBhZnRlciB0aGUgcGFja2V0CiAgICAgIHRhcmdldC9o
ZXhhZ29uOiByZXBvcnQgdGhlIGZhdWx0aW5nIHBhY2tldCBmb3Igc3RhY2sgbGltaXQgZXhjZXB0
aW9ucwogICAgICB0YXJnZXQvaGV4YWdvbjogcmFpc2UgZGVjb2RlIGZhaWx1cmVzIGF0IHRoZSBm
YXVsdGluZyBwYWNrZXQKICAgICAgaHcvaGV4YWdvbjogaG9ub3IgY29uZmlndXJlZCBSQU0gYmFj
a2VuZHMKCk1hcmNvIExpZWJlbCAoMik6CiAgICAgIHRhcmdldC9oZXhhZ29uOiByZWFkIHRoZSBv
bGQgcHJlZGljYXRlIHZhbHVlIHRocm91Z2ggQzQKICAgICAgdGFyZ2V0L2hleGFnb246IGJvdW5k
IHBhY2tldCBsb29rYWhlYWQgdG8gdGhlIGN1cnJlbnQgcGFnZQoKIHRhcmdldC9oZXhhZ29uL2hl
bHBlci5oICAgICAgICAgICAgICAgICAgIHwgIDIgKy0KIHRhcmdldC9oZXhhZ29uL3RyYW5zbGF0
ZS5oICAgICAgICAgICAgICAgIHwgIDYgKysrKy0KIGh3L2hleGFnb24vaGV4LXN1YnN5cy5jICAg
ICAgICAgICAgICAgICAgIHwgMTAgKysrKystLS0KIHRhcmdldC9oZXhhZ29uL2FyY2guYyAgICAg
ICAgICAgICAgICAgICAgIHwgIDkgKysrKy0tLS0KIHRhcmdldC9oZXhhZ29uL2NwdV9oZWxwZXIu
YyAgICAgICAgICAgICAgIHwgIDEgKwogdGFyZ2V0L2hleGFnb24vZ2VucHRyLmMgICAgICAgICAg
ICAgICAgICAgfCAgMyArKy0KIHRhcmdldC9oZXhhZ29uL2hleHN3aS5jICAgICAgICAgICAgICAg
ICAgIHwgIDEgKwogdGFyZ2V0L2hleGFnb24vb3BfaGVscGVyLmMgICAgICAgICAgICAgICAgfCAg
NCArKystCiB0YXJnZXQvaGV4YWdvbi90cmFuc2xhdGUuYyAgICAgICAgICAgICAgICB8IDI4ICsr
KysrKysrKysrKysrKysrKystLS0tCiB0ZXN0cy9xdGVzdC9oZXhhZ29uLWNvbmZpZy10ZXN0LmMg
ICAgICAgICB8IDI2ICsrKysrKysrKysrKysrKysrKysrKwogdGVzdHMvdGNnL2hleGFnb24vcGFj
a2V0X3VzZXIuYyAgICAgICAgICAgfCAzOCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
CiB0ZXN0cy9mdW5jdGlvbmFsL2hleGFnb24vdGVzdF9zeXN0ZXN0cy5weSB8IDE1ICsrKysrKysr
KysrKwogdGVzdHMvdGNnL2hleGFnb24vbWVzb24uYnVpbGQgICAgICAgICAgICAgfCAgMSArCiAx
MyBmaWxlcyBjaGFuZ2VkLCAxMjkgaW5zZXJ0aW9ucygrKSwgMTUgZGVsZXRpb25zKC0pCiBjcmVh
dGUgbW9kZSAxMDA2NDQgdGVzdHMvdGNnL2hleGFnb24vcGFja2V0X3VzZXIuYwo=

