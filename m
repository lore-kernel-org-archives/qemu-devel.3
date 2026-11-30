Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493C560A2616
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iKWwzmTy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bGF2/TKr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY67Z-0002Uh-Mj; Mon, 30 Nov 2026 13:29:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xY67O-0002Mz-7y
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:28:51 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xY67K-0006NB-P6
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:28:48 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUHmVkX3389561
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 18:28:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 tvEzndVBV2S8pvIf8l8bv2MjFkTtACEtLb2VmMf3aKg=; b=iKWwzmTyYwX6qtsy
 tOJnihuFuRpTxhgn+a7VGm0D1aBqV5PZMiAh/zXdoJ2ifBXwAbs+cuK5NSxyoYWq
 KxhUHGp6TM6OjmkN4lESXz0+JFiBLvkMRnGY1UnZDEKZslwFrihG7M2Suh1MPL27
 3A2cDxydrCmNmcFC0UknNh1HzWdv0a+qM/d+9cYmNU59DCgn/UN9v6hz8YvCSZLU
 8vgRQnCLllc0z29nbPvLFPEWOaor1qMsQpmjpd6gxgPhsfB+YhzMOdia07Fen9Rb
 Ommw1DNBMA0LlwN7TbX6/0GX8r9n8DJ3YMf4jXB+SLWWwvdRgVWp5OkYrMqOcsg9
 0x0EQg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndtetx-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 18:28:45 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1b5bbedcdafso523c88.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 10:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796063325; x=1796668125; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tvEzndVBV2S8pvIf8l8bv2MjFkTtACEtLb2VmMf3aKg=;
 b=bGF2/TKr8eJQ9kqpMjGHTOg+82WNDAesPYkKCn/V7zHWIykZnwDj5p9Q9YEssXcCQh
 mBIi1CaGaCes9b7sW8UWKZavqbEO5WPqU4tkJJEoyTqiO7KC4+5NzNqpJTjLUyHs5u2s
 dqsQHPGGf8hL6dq3YTl+/iFQOYaC5rvp0OMNppDVhrN6MdRE31c+dmPjtsbD0c/hCy9v
 HYYGsTNb8PfZDtQ3fSv8uS8/r+aDzlRlkY1zODwiepXzC27zOQeLqx6qT1I8HrMlOUnt
 4ZWmlMQV20IAuk2N1+qd/169UE2a81oiliPz5oao/D/XtJ3hlnUuCkra4xoMwfTQaPXI
 S2UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796063325; x=1796668125;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tvEzndVBV2S8pvIf8l8bv2MjFkTtACEtLb2VmMf3aKg=;
 b=mmApUfFnqrAfp1BHlK0SmW7dPSdFYUxP2KDc9l3HsFdwX+j+6ilrK8OQDZ0iVxFTA3
 yRdOzL0seXzQITEOOrbNMB0akRHM+Wb/0uHmxxBHmsFqE0zwuxCQESRGHuqtGKn57Eg3
 OyKjyeT9kpe8KvAou/tpJEOZYDLX0iuR+87eyx/gVZBGR2O98vIv/rhUs7i7d5I5QGrO
 9uT2CYoiL9sbil0ROzETcUUaFlV66a8F6zDAeQX6pHu7xciZi/RiYTmgr0vl8lTj2iIe
 kpmqfngo6QbcuStacKy2rTHG9gD9iQhmP6rRtmBkhVJnkbtoEUMtLWmvkKUyReqkQK6f
 Iclw==
X-Gm-Message-State: APuU4Z8jtACVfYI1Qk7RXBdLMrooMr9pFzaFBJVdJA7dNiDJJrv/WApa
 MCY/jKQKynbMTf9+4nEmRTSgHPUF7C3eix3NeXXdOcrK+T5x85lxxcY8846dQSLnFfXoL+9fXGH
 vl/kscezZzsJRoBeNDZTuDc7mrjUFxi1YGK/YTDxLx79YfHz8b/qW5f3WsYQQxiky6Q==
X-Gm-Gg: AZFdTZeaCLa7+rmP3pWuKyDuL/fsZzVfErNo2PvMn21lx3kqwZmugI5duSXZPTiXPk6
 gEsqjry+K5mh4A9wOUHs5ycqyt3ffEOv/NANXSK5w1tkHcAQ3wSs/7rEXhFeD3BCBawMV1cZvQf
 W8Tv5RbQHHWz+9qAbc5V2tdIHYcUrgWIXn8pjjEOamb8hM64yl4EFfqzTyMbDOhMKlGslFFlzwB
 KA44un7DNAbBzfSzkGBTu9di/Odxqdeu6o0L/8knI87KroRINfGfObnXKxiIn9F6N7aix3kDEKX
 MMQYJogJq5ZnQC/2Ypo9I1Zyj6Tp9n5a7iwFgCKarj5bnV8gcrDUOM8gtlnYz+unSKgjrs91c1f
 DUA0c2DRmH7KpgK6/OHwhDFNVGx5cywECZ3QEQUAttEc0bwySNmlVr2Gc2LD+QwTXwhkZObEfrW
 7LXsCx+cKhBEZmWPnXJkr0
X-Received: by 2002:a05:701b:231a:b0:1b3:a927:f17a with SMTP id
 a92af1059eb24-1b5567a950fmr30440850c88.5.1796063324802; 
 Mon, 30 Nov 2026 10:28:44 -0800 (PST)
X-Received: by 2002:a05:701b:231a:b0:1b3:a927:f17a with SMTP id
 a92af1059eb24-1b5567a950fmr30440819c88.5.1796063324062; 
 Mon, 30 Nov 2026 10:28:44 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55684c85fsm121343818c88.14.2026.11.30.10.28.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:28:43 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 5/7] target/hexagon: report the faulting packet for stack limit
 exceptions
Date: Mon, 30 Nov 2026 10:28:32 -0800
Message-Id: <20261130182834.3899244-6-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130182834.3899244-1-brian.cain@oss.qualcomm.com>
References: <20261130182834.3899244-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0dc05d cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=ctcHP5N1X2NQA3O8W1oA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: p9eNKuhu0fregNIh04ZzOmjHQ1oAW8bJ
X-Proofpoint-ORIG-GUID: p9eNKuhu0fregNIh04ZzOmjHQ1oAW8bJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfX6gAPI1M/5ccc
 6Y2Th7ba4etrUlRsSb0P+0yAf8vFdk4oeM22n4TI+/U+cfwk7xaGK16UFK7G8/r4Yb7tS/fM0Ug
 vA+hggHBcgvkORH/F/PW6+eYMOIPGEA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfX+HkIrgk9LLe1
 ogLBmdlDZ3JdxJ83cIxQBVhC6xB2Nu8TrdqSGVNAk8s1KdcRtjz92nw5iObW8i0JIsfUbft1SQA
 BlZmZTTimXPPQQSuQ6OvnTfDh4nCuroqwM45Nff4ZSBOoWCFwVwGjdKkbfjUCylWmssM9zPIrhc
 0H7DpJCYTW7nZ7Hzr+gpPp1ecAAt9BWcWR4zw//2YN/coz25MRO4hG+g1kQr99kdCfJL+2kMRHW
 DaSnT5gkRuNTTV0a7ahWf7WI964VjE6rHRjf7tgi9xkOL7QM5zI7MKV/bI7DLokZWTriy3rb3IY
 wJ59esR3TfZPCWP5Z3HgQMZ2tPPTGsxvhfgzGmWj0ReeiTsWDzilaOzWlNVfKr4pXhteYK0XzuV
 nHokXxbwd166nZkTSA8AFOdcTgpXZk4Bm8y2gr2+AKnpQR2tW9k9pqN1fmiySbUiJE/FE9pyY3c
 1PdwjXoGc7LrT/R9Hdg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300073
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

VGhlIHN0YWNrIGxpbWl0IGNoZWNrIHJhaXNlZCB0aGUgZXhjZXB0aW9uIGZyb20gYSBoZWxwZXIg
d2l0aG91dAp1cGRhdGluZyB0aGUgUEMgcmVnaXN0ZXIsIHdoaWNoIGlzIG5vdCBrZXB0IGN1cnJl
bnQgd2hpbGUgYSBwYWNrZXQgcnVucy4KVGhlIGV4Y2VwdGlvbidzIEVMUiB3YXMgd2hhdGV2ZXIg
UEMgd2FzIGxhc3Qgd3JpdHRlbiwgc28gYSBoYW5kbGVyIHRoYXQKc2tpcHBlZCB0aGUgZmF1bHRp
bmcgYWxsb2NmcmFtZSByZXN1bWVkIGF0IGFuIGVhcmxpZXIgcGFja2V0IGFuZCB0b29rCnRoZSBz
YW1lIGV4Y2VwdGlvbiBmb3JldmVyLiAgUGFzcyB0aGUgcGFja2V0J3MgUEMgdG8gdGhlIGhlbHBl
ci4KClRoaXMgZW5hYmxlcyB0aGUgZnJhbWVsaW1pdCBzeXN0ZXN0LgoKUmV2aWV3ZWQtYnk6IFBp
ZXJyaWNrIEJvdXZpZXIgPHBpZXJyaWNrLmJvdXZpZXJAb3NzLnF1YWxjb21tLmNvbT4KU2lnbmVk
LW9mZi1ieTogQnJpYW4gQ2FpbiA8YnJpYW4uY2FpbkBvc3MucXVhbGNvbW0uY29tPgotLS0KIHRh
cmdldC9oZXhhZ29uL2hlbHBlci5oICAgICAgICAgICAgICAgICAgIHwgMiArLQogdGFyZ2V0L2hl
eGFnb24vZ2VucHRyLmMgICAgICAgICAgICAgICAgICAgfCAzICsrLQogdGFyZ2V0L2hleGFnb24v
b3BfaGVscGVyLmMgICAgICAgICAgICAgICAgfCA0ICsrKy0KIHRlc3RzL2Z1bmN0aW9uYWwvaGV4
YWdvbi90ZXN0X3N5c3Rlc3RzLnB5IHwgNSArKysrKwogNCBmaWxlcyBjaGFuZ2VkLCAxMSBpbnNl
cnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3RhcmdldC9oZXhhZ29uL2hl
bHBlci5oIGIvdGFyZ2V0L2hleGFnb24vaGVscGVyLmgKaW5kZXggMjkyY2E4ZWI3YzUuLmU2NThm
ODA2OGY0IDEwMDY0NAotLS0gYS90YXJnZXQvaGV4YWdvbi9oZWxwZXIuaAorKysgYi90YXJnZXQv
aGV4YWdvbi9oZWxwZXIuaApAQCAtMTU4LDcgKzE1OCw3IEBAIERFRl9IRUxQRVJfNShpbnNuX2Nh
Y2hlX29wLCB2b2lkLCBlbnYsIGkzMiwgaW50LCBpbnQsIGkzMikKICNlbmRpZgogCiAjaWYgIWRl
ZmluZWQoQ09ORklHX1VTRVJfT05MWSkKLURFRl9IRUxQRVJfMyhyYWlzZV9zdGFja19vdmVyZmxv
dywgdm9pZCwgZW52LCBpMzIsIGkzMikKK0RFRl9IRUxQRVJfNChyYWlzZV9zdGFja19vdmVyZmxv
dywgdm9pZCwgZW52LCBpMzIsIGkzMiwgaTMyKQogREVGX0hFTFBFUl8yKHN3aSwgdm9pZCwgZW52
LCBpMzIpCiBERUZfSEVMUEVSXzIoY3N3aSwgdm9pZCwgZW52LCBpMzIpCiBERUZfSEVMUEVSXzIo
Y2lhZCwgdm9pZCwgZW52LCBpMzIpCmRpZmYgLS1naXQgYS90YXJnZXQvaGV4YWdvbi9nZW5wdHIu
YyBiL3RhcmdldC9oZXhhZ29uL2dlbnB0ci5jCmluZGV4IDUyNjE1NjI4ZTNmLi45MGI3MWViYzAx
NiAxMDA2NDQKLS0tIGEvdGFyZ2V0L2hleGFnb24vZ2VucHRyLmMKKysrIGIvdGFyZ2V0L2hleGFn
b24vZ2VucHRyLmMKQEAgLTExNTYsNyArMTE1Niw4IEBAIHZvaWQgZ2VuX2ZyYW1lY2hlY2soRGlz
YXNDb250ZXh0ICpjdHgsIFRDR3ZfaTMyIGFkZHIsIFRDR3ZfaTMyIGVhKQogICAgIFRDR0xhYmVs
ICpvayA9IGdlbl9uZXdfbGFiZWwoKTsKICAgICB0Y2dfZ2VuX2JyY29uZF9pMzIoVENHX0NPTkRf
R0VVLCBhZGRyLCBoZXhfZ3ByW0hFWF9SRUdfRlJBTUVMSU1JVF0sIG9rKTsKICAgICBnZW5faGVs
cGVyX3JhaXNlX3N0YWNrX292ZXJmbG93KHRjZ19lbnYsCi0gICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIHRjZ19jb25zdGFudF9pMzIoY3R4LT5pbnNuLT5zbG90KSwgZWEpOworICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgdGNnX2NvbnN0YW50X2kzMihjdHgtPmlu
c24tPnNsb3QpLCBlYSwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHRjZ19j
b25zdGFudF9pMzIoY3R4LT5wa3QucGMpKTsKICAgICBnZW5fc2V0X2xhYmVsKG9rKTsKICNlbmRp
ZgogfQpkaWZmIC0tZ2l0IGEvdGFyZ2V0L2hleGFnb24vb3BfaGVscGVyLmMgYi90YXJnZXQvaGV4
YWdvbi9vcF9oZWxwZXIuYwppbmRleCA3MWIyN2VmMDdmMS4uY2RiNzMxMTYwZWIgMTAwNjQ0Ci0t
LSBhL3RhcmdldC9oZXhhZ29uL29wX2hlbHBlci5jCisrKyBiL3RhcmdldC9oZXhhZ29uL29wX2hl
bHBlci5jCkBAIC0xNjYwLDcgKzE2NjAsNyBAQCB2b2lkIEhFTFBFUih2d2hpc3QxMjhxbSkoQ1BV
SGV4YWdvblN0YXRlICplbnYsIGludDMyX3QgdWlWKQogCiAjaWZuZGVmIENPTkZJR19VU0VSX09O
TFkKIHZvaWQgSEVMUEVSKHJhaXNlX3N0YWNrX292ZXJmbG93KShDUFVIZXhhZ29uU3RhdGUgKmVu
diwgdWludDMyX3Qgc2xvdCwKLSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB1aW50
MzJfdCBiYWR2YSkKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB1aW50MzJfdCBi
YWR2YSwgdWludDMyX3QgcGMpCiB7CiAgICAgLyoKICAgICAgKiBQZXIgc2VjdGlvbiA3LjMuMSBv
ZiB0aGUgVjY3IFByb2dyYW1tZXIncyBSZWZlcmVuY2UsCkBAIC0xNjc3LDYgKzE2NzcsOCBAQCB2
b2lkIEhFTFBFUihyYWlzZV9zdGFja19vdmVyZmxvdykoQ1BVSGV4YWdvblN0YXRlICplbnYsIHVp
bnQzMl90IHNsb3QsCiAgICAgY3MgPSBlbnZfY3B1KGVudik7CiAgICAgY3MtPmV4Y2VwdGlvbl9p
bmRleCA9IEhFWF9FVkVOVF9QUkVDSVNFOwogICAgIGVudi0+Y2F1c2VfY29kZSA9IEhFWF9DQVVT
RV9TVEFDS19MSU1JVDsKKyAgICAvKiBUaGUgUEMgcmVnaXN0ZXIgaXMgbm90IGtlcHQgY3VycmVu
dCwgRUxSIGlzIHRoZSBmYXVsdGluZyBwYWNrZXQgKi8KKyAgICBlbnYtPmdwcltIRVhfUkVHX1BD
XSA9IHBjOwogCiAgICAgaWYgKHNsb3QgPT0gMCkgewogICAgICAgICBlbnYtPnRfc3JlZ1tIRVhf
U1JFR19CQURWQTBdID0gYmFkdmE7CmRpZmYgLS1naXQgYS90ZXN0cy9mdW5jdGlvbmFsL2hleGFn
b24vdGVzdF9zeXN0ZXN0cy5weSBiL3Rlc3RzL2Z1bmN0aW9uYWwvaGV4YWdvbi90ZXN0X3N5c3Rl
c3RzLnB5CmluZGV4IDYwNjU2NzIzMGI5Li5mOTk3NTYzYmFjYSAxMDA3NTUKLS0tIGEvdGVzdHMv
ZnVuY3Rpb25hbC9oZXhhZ29uL3Rlc3Rfc3lzdGVzdHMucHkKKysrIGIvdGVzdHMvZnVuY3Rpb25h
bC9oZXhhZ29uL3Rlc3Rfc3lzdGVzdHMucHkKQEAgLTg3LDYgKzg3LDExIEBAIGRlZiB0ZXN0X2Zs
b2F0X2V4Y3Aoc2VsZik6CiAgICAgICAgIHRoYXQgY2F1c2VkIHRoZW0gY29tbWl0cy4iIiIKICAg
ICAgICAgc2VsZi5ydW5fZXhpdF96ZXJvKCJmbG9hdF9leGNwIikKIAorICAgIGRlZiB0ZXN0X2Zy
YW1lbGltaXQoc2VsZik6CisgICAgICAgICIiImFsbG9jZnJhbWUgcGFzdCBGUkFNRUxJTUlUIGlu
IHVzZXIgbW9kZSByYWlzZXMgdGhlIHN0YWNrIGxpbWl0CisgICAgICAgIGV4Y2VwdGlvbiBhdCB0
aGUgYWxsb2NmcmFtZSBwYWNrZXQuIiIiCisgICAgICAgIHNlbGYucnVuX2V4aXRfemVybygiZnJh
bWVsaW1pdCIpCisKICAgICBkZWYgdGVzdF9hY2Nlc3Moc2VsZik6CiAgICAgICAgICIiImFjY2Vz
cyBjaGVja3MgUl9PS3xXX09LIG9uIF90ZXN0ZmlsZV9hY2Nlc3MuIiIiCiAgICAgICAgIHRlc3Rm
aWxlID0gc2VsZi5zY3JhdGNoX2ZpbGUoIl90ZXN0ZmlsZV9hY2Nlc3MiKQotLSAKMi4zNC4xCgo=

