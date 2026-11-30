Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0BE3606A330
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UXcDaq0V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GxdIYBmY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY67f-0002Y2-Ch; Mon, 30 Nov 2026 13:29:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xY67V-0002Qz-S0
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:28:59 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xY67S-0006Og-2u
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:28:57 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUHnH2P844038
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 18:28:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /Ht6KTMiRtWrPsf+Ovlijwc3foaays0OkFdfUs5BfpI=; b=UXcDaq0VXYIaJL1D
 ezRyBHBCYZ05oZhvh5cZmapWmKGBYzJQ6QmNx8K2xuvPjnfkLnCVq+gZ+BYwE3jO
 kmwVTOI8qpYK88x0xGroIRTizQ4vucmQN+I6unI95VIpARlWA2hXY5FkaulxXJNp
 myEvbicA3tdPguHI2ELLcS2x26eNqqLqJVUNcvcy2A+C17YuTM5PvlMeVirZB6rL
 jIDzFHcBvy6I0/29PzTo4MPfhUuEXZ7r57Jqso4pNMt65axDeWsfj8lfKAFOwiu9
 V4zzolg5a72zby9qMLbFoPf9tPqcqY2eeDxhG03fTvbfEMMUUeXFqGDiq8vmPBUo
 iaegBw==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphrh02-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 18:28:49 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1b59be340dbso2056220c88.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 10:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796063320; x=1796668120; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/Ht6KTMiRtWrPsf+Ovlijwc3foaays0OkFdfUs5BfpI=;
 b=GxdIYBmY+esu5ETx3h76OwiH/s0pWK/mfh/YkRTel3KsU+AxbrdtXn3mqsmGQt7u8T
 edE9LtOXpyooLKClJaJ50bBuQ42Hu4yrGbaqAe+IQWDDAvpxZxaVzE5WYPIpg7a1r4V9
 Qb5xKAkSHqm6U922S4aDDo84mzut+I8ZrroXCXJaK5JTyPF70SsEeLtJgzeBtyqh3fJy
 sV0j7+XcDYF6+m9QOANlzwUy7IvKeZgUZ+1kNUkhrkv++0RruujExto6dTl07j09SeZ/
 g4mQ4wLUXu+LOjen84LJrXRu5slecfzlgUYwZE1uD4dDg2qXDJoiGYQo5eK6gBXR/3xB
 ixSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796063320; x=1796668120;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/Ht6KTMiRtWrPsf+Ovlijwc3foaays0OkFdfUs5BfpI=;
 b=j8i6lEBNEtq8MPcy+1s34hAstppLmnr53VgPxXgPK/V/rIR9PFjY98cEbWySKapPi/
 iSr77yC5/xlcycmustc8eAP0f81YUzUZNT/WFbMuGeQpHAakiNkVbuyublqYzT398ilj
 BY9plvxKwkjrYDWooL0MjWBIv/Iia1l3O9hQHLHS8R9keTiOZSYAVESh/uEQAgl1NwL4
 qe43wYZky7WaQ8BSCu6WTMvjoxM4qapnFaNvMf1RwcaFhI19D0nQnEy04twutMfkJeXJ
 +1+9Wy0Wh5sAidZopFiTG5CVk9jCeQCH4UMiswVQ3pr3ZSpnGuD/mEfLx09wV2wK3j/P
 ZQGw==
X-Gm-Message-State: APuU4Z8nqgm37FZngiB56wDhAscrq7zpIj+hwWFC/IsuLSdgDY9HP4Jo
 WDn/y65yunwrKq6gdTSo4xosuOwmB10gb+znNeLH0mpemWFd6JXlQ6MpiW286esXbiv7olLk0q2
 rUojMNoSbVKAZ1+AjCQXdTbTHK+XDTGN4OPpNFzguOFnergQGI0q28oZAP2R9Ky25Gw==
X-Gm-Gg: AZFdTZdNfDm4YvIG0x92eDImOiv0OXNQjGQavCLIzuBbaoW78gjOZ4Zwl6LpmnpvyMx
 nBlo4V7+MJ8q6gjzpWXqmSZIZB1m/LvawR9QGBPdFaiVCO1fqW/AzKPHid9jB5iX+JOp8M65BAM
 sYsDRz3uzIRQbObZ9BJd9mh9WBBmoSATsT/7B/Tb0wkpLgPJMcCFAqfGKo3PihjAKfUlqe+8r0j
 O+KW/ddce6GnvuCAaNW9gm3xQtLYUjyvxP/jinkCV8+yTnTf7x3nxFiyKEnwOFh0mqwugK9RmRF
 UhWYXdZoIHvcAXc0sV0XUhWyewopfNg8OdiEO0DTdiPO4gJzAXuJLxRR1xNL8WjVhWrPY183RyR
 sHa7acmFgW988tzH3t25SgVBiB4mz/X8JNSz7jqDjSp67J8LkzhMgRIMZuL5/XwHH8a6wMROe7q
 h8Pv4n6abnjR2B9B/vCvwW
X-Received: by 2002:a05:7022:3f01:b0:160:90a3:ca8c with SMTP id
 a92af1059eb24-1b55689f73amr38850540c88.7.1796063320468; 
 Mon, 30 Nov 2026 10:28:40 -0800 (PST)
X-Received: by 2002:a05:7022:3f01:b0:160:90a3:ca8c with SMTP id
 a92af1059eb24-1b55689f73amr38850523c88.7.1796063319922; 
 Mon, 30 Nov 2026 10:28:39 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55684c85fsm121343818c88.14.2026.11.30.10.28.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:28:39 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com, Marco Liebel <marco.liebel@oss.qualcomm.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 2/7] target/hexagon: bound packet lookahead to the current page
Date: Mon, 30 Nov 2026 10:28:29 -0800
Message-Id: <20261130182834.3899244-3-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130182834.3899244-1-brian.cain@oss.qualcomm.com>
References: <20261130182834.3899244-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0dc061 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=LOdbtK4x63e5lU4mKCMA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-GUID: 9ofs5KtieqThBs8yy7cpdmbzy2TiQbxX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfX+v3sGJYfGN6g
 KtQ8Z94yEoGj+5nytsJNoD63BDKS0Ls0GULI4/Tp9vgYXf1DesckcNJV4msTtI3cNbcISdpvcUQ
 fTZOr24ODi05BK1vG4aYVoMAyoCHFI0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfX/S7QHmP3W0/A
 5GmR1nqlRF26fBscrXKpun3Zz2V16gCaPyhgA9/ede/4JbgLx+lwM4Mu5BenWinECTVHNgGvI2T
 vIkfLxgbh4LhdAIWuYLGCZoSg39W07BoXu3MVHxvnZYKiDynfMfrGYrSYufi0qaUW5zUCwwzMCD
 KeapiR5C/N/gC+N53l8SzhsBB/lLCpgOL/Dsyrk3AX2Sd6CGDCdQ5wMC6oipjxaHvqC7kSN1mPW
 D0hqEtNh3FYXqhihIJYRJafRiv0h20ltrIuanlLVLLf/96chMAZAueM0p30uK+mEKvKBIgiRdgZ
 +LA0QRbiA83BvBtojPJLaMEnOYTmdS2eg6Sfo26vgYkRjKdjOf2uUR4OHzgjxy1JzXTkbEcJIH7
 dgVOApLTfFhyF40NKThB0T4uySCJHyHvQyvLNFhGJXGTi0b2JFPm0qC8daws+o47k8N55U/pypG
 sAq664xB9jpv7SKPsIw==
X-Proofpoint-ORIG-GUID: 9ofs5KtieqThBs8yy7cpdmbzy2TiQbxX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300073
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogTWFyY28gTGllYmVsIDxtYXJjby5saWViZWxAb3NzLnF1YWxjb21tLmNvbT4KCkRvIG5v
dCBmZXRjaCBhbiB1bm1hcHBlZCBwYWdlIHdoaWxlIGRlY2lkaW5nIHdoZXJlIHRvIGVuZCBhIFRC
LgpUaGlzIGxldHMgY29tcGxldGUgcGFja2V0cyByZXRpcmUgYmVmb3JlIGEgc3RyYWRkbGluZyBw
YWNrZXQgZmF1bHRzLAphbmQgcHJlc2VydmVzIHRoZSBjb3JyZWN0IHBhY2tldCByZXN0YXJ0IGFk
ZHJlc3MuCgpTaWduZWQtb2ZmLWJ5OiBNYXJjbyBMaWViZWwgPG1hcmNvLmxpZWJlbEBvc3MucXVh
bGNvbW0uY29tPgpSZXZpZXdlZC1ieTogUGllcnJpY2sgQm91dmllciA8cGllcnJpY2suYm91dmll
ckBvc3MucXVhbGNvbW0uY29tPgpSZXZpZXdlZC1ieTogQnJpYW4gQ2FpbiA8YnJpYW4uY2FpbkBv
c3MucXVhbGNvbW0uY29tPgpTaWduZWQtb2ZmLWJ5OiBCcmlhbiBDYWluIDxicmlhbi5jYWluQG9z
cy5xdWFsY29tbS5jb20+Ci0tLQogdGFyZ2V0L2hleGFnb24vdHJhbnNsYXRlLmMgfCA1ICsrKysr
CiAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvdGFyZ2V0L2hl
eGFnb24vdHJhbnNsYXRlLmMgYi90YXJnZXQvaGV4YWdvbi90cmFuc2xhdGUuYwppbmRleCAxMWIz
OTE3Yjk2Yy4uNzk2ZDMyYmZmOTUgMTAwNjQ0Ci0tLSBhL3RhcmdldC9oZXhhZ29uL3RyYW5zbGF0
ZS5jCisrKyBiL3RhcmdldC9oZXhhZ29uL3RyYW5zbGF0ZS5jCkBAIC0xNjIxLDYgKzE2MjEsMTEg
QEAgc3RhdGljIGJvb2wgcGt0X2Nyb3NzZXNfcGFnZShDUFVIZXhhZ29uU3RhdGUgKmVudiwgRGlz
YXNDb250ZXh0ICpjdHgpCiAgICAgaW50IG53b3JkczsKIAogICAgIGZvciAobndvcmRzID0gMDsg
IWZvdW5kX2VuZCAmJiBud29yZHMgPCBQQUNLRVRfV09SRFNfTUFYOyBud29yZHMrKykgeworICAg
ICAgICAvKiBMb29rIGFoZWFkIG9ubHkgb24gdGhpcyBwYWdlOyBhIGZhdWx0IG11c3Qgbm90IGRp
c2NhcmQgdGhpcyBUQi4gKi8KKyAgICAgICAgaWYgKGN0eC0+YmFzZS5wY19uZXh0ICsgbndvcmRz
ICogc2l6ZW9mKHVpbnQzMl90KSAtIHBhZ2Vfc3RhcnQgPj0KKyAgICAgICAgICAgIFRBUkdFVF9Q
QUdFX1NJWkUpIHsKKyAgICAgICAgICAgIHJldHVybiB0cnVlOworICAgICAgICB9CiAgICAgICAg
IHVpbnQzMl90IHdvcmQgPSB0cmFuc2xhdG9yX2xkbF9lbmQoZW52LCAmY3R4LT5iYXNlLAogICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGN0eC0+YmFzZS5wY19uZXh0
CiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgKyBud29yZHMgKiBz
aXplb2YodWludDMyX3QpLAotLSAKMi4zNC4xCgo=

