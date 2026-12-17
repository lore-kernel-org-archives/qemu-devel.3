Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE399606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UzroIHGh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VQMq4QhW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe0sd-0002oz-OM; Wed, 16 Dec 2026 21:06:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sN-0002lW-El
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:05:47 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sL-00007G-Nu
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:05:47 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGNtpvd1361481
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 qcppdkim1; bh=TVigSzubgw2PWi0K6s5huo2qigxWPqEtTuyDShw0K7k=; b=Uz
 roIHGhNX1rQRxFiypa2urxv4jJHEpH0zr4y1PeLZ34xtMrkywckrGN0wssBjMZuy
 CDioGxL0GIUGnCKVI8ZXvXgzcbFr6dMlgTaeY7tCzIeGTzn4gLKPhl56NBLlOydW
 DQ5BtgLf4Y94Qq5M7H7slqf5n+M5ezquhCFujtTwqVlwDe7OtJmCDATbjiyE+9P5
 qU0gDah+rp+pVva2GeeJlar22l+jHbh3tEHBJi83dji/jlLqINlTiZYy41cBe+qq
 aExbsd3m5R5Wmu9RyAYL5eLWGLiJm8HjqB3mJOK+dhE7B2ehKst5FmR1X7hj+JWw
 ZLbtMrmVRnNy51cujmbg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxhyup-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:34 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-3869865a304so526706eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797473133; x=1798077933; darn=nongnu.org;
 h=content-transfer-encoding:content-type:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=TVigSzubgw2PWi0K6s5huo2qigxWPqEtTuyDShw0K7k=;
 b=VQMq4QhWfmv2TbVUjdSvbtDCtc8BcRzoK4kEDMQUieTuZyRmQeho06xJL/Gust6VoP
 53rgfNOt/82rGkPUxyR3o6VtkeGCgKtBNN0mgHeJ5/JmPABlD2YCEoqIMEECdflHRSZc
 wnhRYDC0xQgHgkZieoq9a8IYsehpqv1DEbtC5BkHfpVE5JX8DwBwtDM8nii84UJnAUhX
 1S0APUy5eg+YbC/8oiQdlXJx7dYeW84HEtSBE0GyDAn/P52HJMbanGFJ+YNB3u86Hl7Y
 DmUv5EKqcNe1Q1fUyvaZMmVrqbTqj6krutsgW4hP6zmhAf39HTMAUAz5oVwu7QTUcaYv
 KMVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797473133; x=1798077933;
 h=content-transfer-encoding:content-type:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TVigSzubgw2PWi0K6s5huo2qigxWPqEtTuyDShw0K7k=;
 b=IWNU9zetORbst63yyzaCQ6t4GH2IQgT5VJLR5te5ukhxzJ2IcO/7NT0mEdSWWvEsZg
 RSGGgnejKY7pvFG+8lFuWpwupUQCMiiA+Xme0zrWyOgmHGiBzw6jPms+YC7JXlnPkpIL
 WyjxHhgTjlM1bQ5cAiC+fcX73mxXYBZ5mfTgiMOOqxA9uVJ7nxHourA6RZ9ce5RVnmmw
 peN3n4DYLs/0tUF+PstLMtuzaSkG+AV8dwzNYmCQTPWX9/XJZk+0wDvaN+uqc2lab0zF
 lXsz2OadGj/VGYIrCd3nh/EUivLLy67PAW7RAHVMTOx+tq36FvQ+Vq6FUFfZDOUFjtm6
 6qkA==
X-Gm-Message-State: AB4q+uEp2wCmYcMQ9uS5KIMh5hLSb43Cubj8Ja51jCeZV+msF8KRCkLH
 0tFGt2y2b0dG3NlfzFCbdnN9JdVICP2bHUbGceTEBR/ietFTxuA7SxLI8yQyOZ5M6r+4yxPReLE
 +TYQQc5e1kFJLET4ruWaanok9hpopQLoFZkwu1Iedn314C/+6KZYBt0i91FU30oHwNQ==
X-Gm-Gg: AZFdTZchoclMgkKXoEQ6w6Y07R/A+73nqn2OGE/yZNdwnUJUlms6r//MXDLERiF7quD
 WW9gn2OAqE0UmMIlf4yWA79H1o+UoaDWD6bPrV1WbBBlrRWBKkzx4l+FWabf6xruBg5P7V4rCTk
 JM/XX79+0RHzbt1aRuJDYI1PUuKAv3M7vmhOGPVUMyExWk/znKbcF+zYG1sD3cTjm2Mey5MWVuo
 c3bcl0lwZa7Y8H/xAwrzWE0g7+fsQvv5zuDVVQZDBbbRsLD5JuK3VpYNnN1fuKppOKm8DeFzE9T
 CaHKx4f0zkfpmN+ABX/Oq9Y+0HwD80HzBkfAUcZ9JLfsax/l/drB7aBEHFB81FmCA2OBTyuKD5D
 sg4/cWGzUbK4PSVgxYGj6KZRZflCEZie9VxUrcujPIF1H/U4XXLBGlPH1gebbFaVUqUFFBOrtD2
 OvGDULfbCVHRQ5xPTC+eiSrA/hVPQWBV3v
X-Received: by 2002:a05:7300:3b1f:b0:387:4cfc:7ea0 with SMTP id
 5a478bee46e88-38a721ebca0mr287048eec.2.1797473133172; 
 Wed, 16 Dec 2026 18:05:33 -0800 (PST)
X-Received: by 2002:a05:7300:3b1f:b0:387:4cfc:7ea0 with SMTP id
 5a478bee46e88-38a721ebca0mr287024eec.2.1797473132709; 
 Wed, 16 Dec 2026 18:05:32 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9ee9sm16012037eec.7.2026.12.16.18.05.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 18:05:31 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PULL 12/35] target/hexagon: report architecture name to gdbstub
Date: Wed, 16 Dec 2026 18:04:40 -0800
Message-Id: <20261217020503.579134-13-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
References: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-GUID: dPU9IYbRnBkicW-Ligv609yx-RUbU3_0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX0Q1zEfYTDw+d
 oCArqSrpbX10X97QflOpRwPqOoyKx6bylmI3dnyQ6Ek/eJAmlIaaxltBr3mUEt6GrjB7JfxOHjA
 yW8zG+XfWXvI3C8GOUi7x3Ox5R2wqZY=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23436e cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=OPIrRinFT4dddJ6bA10A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX36WcIvIa8YB9
 KfiF31qeR2BiuKswaV3Dk4sfS7lquKMC4A0yISgBYQfeCmiskNEaFpXP0SjFcNF6mnZcd76IaHI
 UZO9CKgyjixWWQh8T2A5ZfUv+v2XWV2Goy46IGMqTgdugN+dov0fMA9iN8DbDYxF/TdGQmQG8e3
 wX144XrjEZPUv57j3je/cPPJM7kG9Dqoeg8/hGzizp4X8Cy44csNPTY9Z7b0UOX+OFwwboRcfQl
 anRIS97mjy/5Hw3bTnXUI5yrKNYVWQxhZ6pm7Rc+BEmzfoxwCfRoTnItLykJKy6icNs5ACxwCWK
 w0+ZHzaN/5imH0rNHAsAH6PpaDxx4VLYj67D3hX0/y7iHu7gDU40kXFJpyUJyYpYc7P0YmZEH4H
 6Mk0s1ep3+q8DdoXfK1Yc5sq8WWI0GuKivqL6+L4DLd+UbFZ5RtGA+xQk4HP1U2wnz/aF4byGPB
 qzlz/yjCfyJ3OWe8LLg==
X-Proofpoint-ORIG-GUID: dPU9IYbRnBkicW-Ligv609yx-RUbU3_0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170008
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogUGllcnJpY2sgQm91dmllciA8cGllcnJpY2suYm91dmllckBvc3MucXVhbGNvbW0uY29t
PgoKV2l0aG91dCBnZGJfYXJjaF9uYW1lLCB0YXJnZXQueG1sIGNvbnRhaW5zIG5vIDxhcmNoaXRl
Y3R1cmU+IGVsZW1lbnQsCm9ubHkgeGk6aW5jbHVkZSBvZiBoZXhhZ29uLWNvcmUueG1sLCBoZXhh
Z29uLWh2eC54bWwgYW5kIGhleGFnb24tc3lzLnhtbC4KCkxMREIgb25seSBmb2xsb3dzIHRob3Nl
IGluY2x1ZGVzIHdoZW4gaXQgYWxyZWFkeSBrbm93cyB0aGUgdGFyZ2V0CmFyY2hpdGVjdHVyZS4g
V2hlbiBjb25uZWN0aW5nIHdpdGggZ2RiLXJlbW90ZSBiZWZvcmUgYW55IG1vZHVsZSBpcwpsb2Fk
ZWQsIGl0IGRvZXMgbm90LCBzbyBpdCBuZXZlciByZWFkcyBhbnkgcmVnaXN0ZXIgZGVzY3JpcHRp
b24gYW5kCmZhaWxzIHdpdGggInRoZSBkZWJ1ZyBzZXJ2ZXIgZGlkIG5vdCBkZXNjcmliZSBhbnkg
cmVnaXN0ZXJzIi4gU3RvcHMKYXJlIHRoZW4gcmVwb3J0ZWQgYXMgU0lHVFJBUCB3aXRoIG5vIHBj
LCBhbmQgYnJlYWtwb2ludHMgY2FuJ3QgYmUKbWF0Y2hlZC4KClJlcG9ydCAiaGV4YWdvbiIgYXMg
YXJjaGl0ZWN0dXJlIG5hbWUsIHNvIExMREIgY2FuIHVzZSBpdCBhcyB0cmlwbGUuCgpTaWduZWQt
b2ZmLWJ5OiBQaWVycmljayBCb3V2aWVyIDxwaWVycmljay5ib3V2aWVyQG9zcy5xdWFsY29tbS5j
b20+ClJldmlld2VkLWJ5OiBQaGlsaXBwZSBNYXRoaWV1LURhdWTDqSA8cGhpbG1kQG9zcy5xdWFs
Y29tbS5jb20+ClJldmlld2VkLWJ5OiBCcmlhbiBDYWluIDxicmlhbi5jYWluQG9zcy5xdWFsY29t
bS5jb20+ClNpZ25lZC1vZmYtYnk6IEJyaWFuIENhaW4gPGJyaWFuLmNhaW5Ab3NzLnF1YWxjb21t
LmNvbT4KLS0tCiB0YXJnZXQvaGV4YWdvbi9jcHUuYyB8IDYgKysrKysrCiAxIGZpbGUgY2hhbmdl
ZCwgNiBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvdGFyZ2V0L2hleGFnb24vY3B1LmMgYi90
YXJnZXQvaGV4YWdvbi9jcHUuYwppbmRleCAzNTc1YjMxZDE5Ni4uZTE4MGI3N2ZiZDUgMTAwNjQ0
Ci0tLSBhL3RhcmdldC9oZXhhZ29uL2NwdS5jCisrKyBiL3RhcmdldC9oZXhhZ29uL2NwdS5jCkBA
IC05NDEsNiArOTQxLDExIEBAIHN0YXRpYyBjb25zdCBUQ0dDUFVPcHMgaGV4YWdvbl90Y2dfb3Bz
ID0gewogI2VuZGlmIC8qICFDT05GSUdfVVNFUl9PTkxZICovCiB9OwogCitzdGF0aWMgY29uc3Qg
Z2NoYXIgKmhleGFnb25fZ2RiX2FyY2hfbmFtZShDUFVTdGF0ZSAqY3MpCit7CisgICAgcmV0dXJu
ICJoZXhhZ29uIjsKK30KKwogc3RhdGljIHZvaWQgaGV4YWdvbl9jcHVfY2xhc3NfaW5pdChPYmpl
Y3RDbGFzcyAqYywgY29uc3Qgdm9pZCAqZGF0YSkKIHsKICAgICBIZXhhZ29uQ1BVQ2xhc3MgKm1j
YyA9IEhFWEFHT05fQ1BVX0NMQVNTKGMpOwpAQCAtOTY0LDYgKzk2OSw3IEBAIHN0YXRpYyB2b2lk
IGhleGFnb25fY3B1X2NsYXNzX2luaXQoT2JqZWN0Q2xhc3MgKmMsIGNvbnN0IHZvaWQgKmRhdGEp
CiAgICAgY2MtPmdkYl93cml0ZV9yZWdpc3RlciA9IGhleGFnb25fZ2RiX3dyaXRlX3JlZ2lzdGVy
OwogICAgIGNjLT5nZGJfc3RvcF9iZWZvcmVfd2F0Y2hwb2ludCA9IHRydWU7CiAgICAgY2MtPmdk
Yl9jb3JlX3htbF9maWxlID0gImhleGFnb24tY29yZS54bWwiOworICAgIGNjLT5nZGJfYXJjaF9u
YW1lID0gaGV4YWdvbl9nZGJfYXJjaF9uYW1lOwogICAgIGNjLT5kaXNhc19zZXRfaW5mbyA9IGhl
eGFnb25fY3B1X2Rpc2FzX3NldF9pbmZvOwogI2lmbmRlZiBDT05GSUdfVVNFUl9PTkxZCiAgICAg
Y2MtPnN5c2VtdV9vcHMgPSAmaGV4YWdvbl9zeXNlbXVfb3BzOwotLSAKMi4zNC4xCgo=

