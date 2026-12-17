Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D16606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cWEH4/Jx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QJDrnIDN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe0t4-0003GD-T6; Wed, 16 Dec 2026 21:06:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sj-0002wG-CE
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:10 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sh-0002Mp-1A
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:09 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGNu0jP3670711
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:06:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 rCqHWWXVr9jCDWT/oEUxk26XYWcVOPZjavM6I4vpJig=; b=cWEH4/Jxbu7QtgGF
 bpp/mkeFvX9mbvOgd6jmDGLK/FesgvjL5O4g5sYRS6AaiD/ISBvJgjVCNGCQPb5H
 UAfxU14euXbG9GaK+zzrrcT7D2u0Cadb/fzyXJvlin6XK7VP8h8QSD20mic6iMYC
 ofYVu0wugL6B8FBuQvGZuJYlbybcDtIi5PYNx+j2DPjakd9hC1ob65T2qjhjKWQZ
 7Ao4sNNLHnWnpkLhw3mQ/CE+kgB/EEsrUINETY3VBDLdNeYDi+U8R1x4Pbfk2b60
 qoBGP3fULHZqWJZDM0VKLwyeNNmUNToff7miDH3/P5Z7eAtAHU1zIIB1i+H2wHij
 wcRCiQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn1bjs-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:06:04 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-375bac6bd21so201402eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797473164; x=1798077964; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rCqHWWXVr9jCDWT/oEUxk26XYWcVOPZjavM6I4vpJig=;
 b=QJDrnIDNUK4il2YLNQ1erPkffA/dmGfdjnxfOqXC4/rKxZtKx1Cn+SlQKdlxUTMEWn
 0qHL9tW22Xb3ZSndsB2TfMvJHHGKv1NpV+hbWXNsHlcdg1Uy2IYPbOprtT61yi+4yik4
 KiXF7M61Mkqv+15t/yXipitQYbQcAJqZf3R0Fismm8diqK1Y7Hbj7HVbriQpMlNn48fC
 /cnAc3E2bQxCTf84fzy4KwR9kiEwNeXGEesrfvtPFB1OUlS3CYdwBUWokj9aUPsv0h4q
 AwzYmgg7mPMcsbZP6qGUc28iIUQEj2s0nE85io/CZ/QePuG4DmQ48cVmFPOobZJLF0Bi
 rRDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797473164; x=1798077964;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rCqHWWXVr9jCDWT/oEUxk26XYWcVOPZjavM6I4vpJig=;
 b=ktVI/Ra15Cmwj8XZYbro6bi+33f1hQtFi2RzpJZeqEFj4KV/2fRkO7sw6KQyVC4/Bq
 WYVUwojif/v5X3306TEugRuZhZ+lZAqLX8FGx6Fv1zn5ZFjwK95NQk7vp6tRJk0fB2K1
 dB7akLfNPw6akxLg5Utr1XSjnSzdI852tUCPuUF30w+xRgGxqqIKf/gnqEsaeNtorW9K
 6jgNt9tOK7C9EIXycK6lI420iZnq6XBvChyDU7yNQJbngodGtvV5maW17/1+LbhsYnCj
 8CkMYIEO6fdQcCu4Sh/udao2kPbwtotomGd/ucJTX2VNoZfjOvtB3tBEmLHVqJOWI8OT
 xw0w==
X-Gm-Message-State: AB4q+uHTsk0xwpxz2oJ3bF3xLQjq5K2942DNOtvWqn1Sg1IbDWBrLV9M
 S+lWElz30Qj/+ulQNyrn24FSNm5drRtZF48mDdRDEUxuH4hxACsSVH/Fosv9SRuevuFFnwoCM0l
 QxxdDhiPQtehHjta4voDv+3jZCKGgUTBFvcXA5QFkhALFvmmTRsAQkzjvLo/Gj3crwg==
X-Gm-Gg: AZFdTZdsiUUGUzGEIpok9Gfxnr0eyVYecnB1zXm2op0AF8+qg2iub92i5uDOOXs+etX
 Qrxg/lBCJd67iiODATryFyh1R/A1i6U8HLFBL7LsN9Yvs/FBVmIYfs3JPNmMK47autYVepAuZ2l
 NeP5slFX0/O87uhXpZZOy95AmUBiq1y33uqL4KcZhICRDKzq4fLtuZIXs+iVe2gEj5tGlLpRAsA
 A8FNI7EDy9roCzDbODE8r1nmzGGgJZHz13Z3a1+yQZnnM3hKe62Or4xWlXHRomXFxEJzyH/Mu29
 6olj6hL4hoRXKhaO91d+RWoSxRaLLxaHHd6caE5av3uHf2j31YmjbFHpYGW4DC5r/M09U4AcD8d
 Z9LbUo3UsTBVmYdy1TWNxXAF8PMEPN2l3n1tfVUNEwjM5OkeK7nW6wpr/LbrSS1NkFnYwa1e90I
 LqVf9mO4zruRdVl1CpWEfg7CHmnGOECEyH
X-Received: by 2002:a05:7300:1485:b0:38a:2582:f241 with SMTP id
 5a478bee46e88-38a658dff0emr2723772eec.8.1797473164109; 
 Wed, 16 Dec 2026 18:06:04 -0800 (PST)
X-Received: by 2002:a05:7300:1485:b0:38a:2582:f241 with SMTP id
 5a478bee46e88-38a658dff0emr2723745eec.8.1797473163453; 
 Wed, 16 Dec 2026 18:06:03 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9ee9sm16012037eec.7.2026.12.16.18.06.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 18:06:02 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 30/35] roms: add hexagonMVM submodule and minivm build
Date: Wed, 16 Dec 2026 18:04:58 -0800
Message-Id: <20261217020503.579134-31-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
References: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-ORIG-GUID: wLYH7yjSpiTvlco2aPJEWc7aGpFWUDOq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX+QbDXPkilxRs
 5JkJFDoF3CQ13L+cVEvutKZnHxs1i36Bv+vKE4zI4iievVCbWi8qeroQxNtW8qNo5Ebw56MG9uh
 itPQuQ3wpsDM1FsbRpQXSENzfW9RN1lCNljDfHn/pgreMq4d11PoDivw7JkSYXSD+ssWlTqkQ7O
 S+9Yh/lhcrEVo9NUvYCj0766eVNy+ix/oa8IZE/SyoyyzwoY9NmBm90iZ4qS5f25KhLzSYThJgA
 Q6icOBPEhGX9O2eRFCFk7dcXs6pD+PhH4o8synNbDGyTkatzAWlA+ZMMD4TdQ4Mmc2WGMhmXo0o
 ma3W9iMZiH0xa1229qg+gKrNiT2IJbI6eAG0Ue/f/Hq7pRM/U8tvIc/Iwj/epTJR8F6gzke+qWN
 kW8RHYfHgupTZes9/IrbK3Adri4kfs+eQIz0NHU9h5yiQNYt4oo8a6zzCEuMJjj7xDuUx6kBE8U
 3M3GIGUhu5vMF1o1i9g==
X-Proofpoint-GUID: wLYH7yjSpiTvlco2aPJEWc7aGpFWUDOq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX/GqfIWPZ/ww3
 fN961urHn4Ehrn7u4k+B/efAZRD2bLZXZVqAtDPAPNk5n++Atou3Z1NbDe5gBnMa6WayVJCoZzJ
 pi1yxy4l2R24XfOZJhVeVc13fsBhJRg=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23438c cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=Ob4EKmmQrAjYPEsNCAQA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

bWluaXZtIGlzIGEgSGV4YWdvbiBWaXJ0dWFsIE1hY2hpbmUgbW9uaXRvci4KCkJ1aWxkIGl0IHdp
dGg6CgogIG1ha2UgLUMgcm9tcyBoZXhhZ29uLW1pbml2bS08bWFjaGluZT4KClRoaXMgbmVlZHMg
dGhlIFJ1c3QgbmlnaHRseSB0aGF0IGhleGFnb25NVk0gcGlucyBhbmQgbGxkIGNhbGxlZApoZXhh
Z29uLXVua25vd24tbm9uZS1lbGYtbGQubGxkIGluIFBBVEguCgpSZXZpZXdlZC1ieTogUGllcnJp
Y2sgQm91dmllciA8cGllcnJpY2suYm91dmllckBvc3MucXVhbGNvbW0uY29tPgpTaWduZWQtb2Zm
LWJ5OiBCcmlhbiBDYWluIDxicmlhbi5jYWluQG9zcy5xdWFsY29tbS5jb20+Ci0tLQogTUFJTlRB
SU5FUlMgICAgIHwgIDEgKwogLmdpdG1vZHVsZXMgICAgIHwgIDMgKysrCiByb21zL01ha2VmaWxl
ICAgfCAyNiArKysrKysrKysrKysrKysrKysrKysrKysrKwogcm9tcy9oZXhhZ29uTVZNIHwgIDEg
KwogNCBmaWxlcyBjaGFuZ2VkLCAzMSBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxNjAwMDAg
cm9tcy9oZXhhZ29uTVZNCgpkaWZmIC0tZ2l0IGEvTUFJTlRBSU5FUlMgYi9NQUlOVEFJTkVSUwpp
bmRleCBhZDlkZmM0Mzg5OC4uZTM1YzhkODY1YTAgMTAwNjQ0Ci0tLSBhL01BSU5UQUlORVJTCisr
KyBiL01BSU5UQUlORVJTCkBAIC0xMzk5LDYgKzEzOTksNyBAQCBGOiBkb2NzL2RldmVsL2hleGFn
b24tc3lzLnJzdAogRjogcGMtYmlvcy9oZXhhZ29uKgogRjogcm9tcy9oZXhhZ29uLWh5cGVydmlz
b3IKIEY6IHJvbXMvaGV4YWdvbi1oeXBlcnZpc29yLXZlcnNpb24KK0Y6IHJvbXMvaGV4YWdvbk1W
TQogCiBMb29uZ0FyY2ggTWFjaGluZXMKIC0tLS0tLS0tLS0tLS0tLS0tLQpkaWZmIC0tZ2l0IGEv
LmdpdG1vZHVsZXMgYi8uZ2l0bW9kdWxlcwppbmRleCA3MDQyYjU5OWY2NS4uMWE5OWIyNjk5NGUg
MTAwNjQ0Ci0tLSBhLy5naXRtb2R1bGVzCisrKyBiLy5naXRtb2R1bGVzCkBAIC00OCwzICs0OCw2
IEBACiBbc3VibW9kdWxlICJyb21zL2hleGFnb24taHlwZXJ2aXNvciJdCiAJcGF0aCA9IHJvbXMv
aGV4YWdvbi1oeXBlcnZpc29yCiAJdXJsID0gaHR0cHM6Ly9naXRsYWIuY29tL3FlbXUtcHJvamVj
dC9oZXhhZ29uLWh5cGVydmlzb3IuZ2l0Citbc3VibW9kdWxlICJyb21zL2hleGFnb25NVk0iXQor
CXBhdGggPSByb21zL2hleGFnb25NVk0KKwl1cmwgPSBodHRwczovL2dpdGxhYi5jb20vcWVtdS1w
cm9qZWN0L2hleGFnb25NVk0uZ2l0CmRpZmYgLS1naXQgYS9yb21zL01ha2VmaWxlIGIvcm9tcy9N
YWtlZmlsZQppbmRleCBiY2RlNjgzNTg1MS4uNmVkY2EyYjk1MzMgMTAwNjQ0Ci0tLSBhL3JvbXMv
TWFrZWZpbGUKKysrIGIvcm9tcy9NYWtlZmlsZQpAQCAtNzUsNiArNzUsMTIgQEAgZGVmYXVsdCBo
ZWxwOgogCUBlY2hvICIgIHFib290ICAgICAgICAgICAgICAtLSB1cGRhdGUgcWJvb3QiCiAJQGVj
aG8gIiAgaHBwYS1maXJtd2FyZSAgICAgIC0tIHVwZGF0ZSAzMi0gYW5kIDY0LWJpdCBocHBhIGZp
cm13YXJlIgogCUBlY2hvICIgIGhleGFnb24tcWNzNjQ5MC1jZHNwIC0tIHVwZGF0ZSBIMiBmaXJt
d2FyZSBmb3IgcWNzNjQ5MC1jZHNwIgorCUBlY2hvICIgIGhleGFnb24tbWluaXZtLXFjczY0OTAt
Y2RzcCAtLSB1cGRhdGUgbWluaXZtIGZpcm13YXJlIGZvciBxY3M2NDkwLWNkc3AiCisJQGVjaG8g
IiAgaGV4YWdvbi1taW5pdm0tc204OTc1LW5zcCAtLSB1cGRhdGUgbWluaXZtIGZpcm13YXJlIGZv
ciBzbTg5NzUtbnNwIgorCUBlY2hvICIgIGhleGFnb24tbWluaXZtLXNhODc3NXAtY2RzcCAtLSB1
cGRhdGUgbWluaXZtIGZpcm13YXJlIGZvciBzYTg3NzVwLWNkc3AiCisJQGVjaG8gIiAgaGV4YWdv
bi1taW5pdm0tc2M4NDgweHAtbnNwMCAtLSB1cGRhdGUgbWluaXZtIGZpcm13YXJlIGZvciBzYzg0
ODB4cC1uc3AwIgorCUBlY2hvICIgIGhleGFnb24tbWluaXZtLXNhODc5N3AtbnNwMCAtLSB1cGRh
dGUgbWluaXZtIGZpcm13YXJlIGZvciBzYTg3OTdwLW5zcDAiCisJQGVjaG8gIiAgaGV4YWdvbi1t
aW5pdm0tc2ltIC0tIHVwZGF0ZSBtaW5pdm0gZmlybXdhcmUgZm9yIHRoZSBzaW0gbWFjaGluZSIK
IAlAZWNobyAiICBoZXhhZ29uLXNtODk3NS1uc3AgLS0gdXBkYXRlIEgyIGZpcm13YXJlIGZvciBz
bTg5NzUtbnNwIgogCUBlY2hvICIgIGhleGFnb24tc2E4Nzc1cC1jZHNwIC0tIHVwZGF0ZSBIMiBm
aXJtd2FyZSBmb3Igc2E4Nzc1cC1jZHNwIgogCUBlY2hvICIgIGhleGFnb24tc2M4NDgweHAtbnNw
MCAtLSB1cGRhdGUgSDIgZmlybXdhcmUgZm9yIHNjODQ4MHhwLW5zcDAiCkBAIC0yNDcsNiArMjUz
LDI2IEBAIGhleGFnb25faDJfY29tbW9uX2ZsYWdzID0gVVNFX1BLVz0wIFRBUkdFVD1vcHQgTlVM
TF9BTkdFTF9UUkFQPTEgXAogCUgyS19HSVRfQ09NTUlUX0xPTkc9MHgkKEgyS19DT01NSVQpIFwK
IAlKRkxBRz0taiQoc2hlbGwgbnByb2MpCiAKKyMgTmVlZHMgdGhlIFJ1c3QgdG9vbGNoYWluIHBp
bm5lZCBieSBoZXhhZ29uTVZNIGFuZCBhIEhleGFnb24gTExWTSBsaW5rZXIgb24KKyMgUEFUSC4g
IFRoZSBwaW5uZWQgdG9vbGNoYWluIGlzIG5hbWVkIGluIGhleGFnb25NVk0vcnVzdC10b29sY2hh
aW4udG9tbC4gZ2V0CisjIGl0IHdpdGggcnVzdHVwLCBlLmcuICJjZCByb21zL2hleGFnb25NVk0g
JiYgcnVzdHVwIHRvb2xjaGFpbiBpbnN0YWxsIi4KK2hleGFnb25fbWluaXZtIDo9IGhleGFnb24t
bWluaXZtLXFjczY0OTAtY2RzcCBoZXhhZ29uLW1pbml2bS1zbTg5NzUtbnNwIFwKKwloZXhhZ29u
LW1pbml2bS1zYTg3NzVwLWNkc3AgaGV4YWdvbi1taW5pdm0tc2M4NDgweHAtbnNwMCBcCisJaGV4
YWdvbi1taW5pdm0tc2E4Nzk3cC1uc3AwIGhleGFnb24tbWluaXZtLXNpbQorCisuUEhPTlk6ICQo
aGV4YWdvbl9taW5pdm0pCitoZXhhZ29uLW1pbml2bS1xY3M2NDkwLWNkc3A6IG1pbml2bV9sb2Fk
X2FkZHIgPSAweDg4ZjAwMDAwCitoZXhhZ29uLW1pbml2bS1zYTg3NzVwLWNkc3A6IG1pbml2bV9s
b2FkX2FkZHIgPSAweDliODAwMDAwCitoZXhhZ29uLW1pbml2bS1zYzg0ODB4cC1uc3AwOiBtaW5p
dm1fbG9hZF9hZGRyID0gMHg4ZDkwMDAwMAoraGV4YWdvbi1taW5pdm0tc2E4Nzk3cC1uc3AwOiBt
aW5pdm1fbG9hZF9hZGRyID0gMHg4ZDkwMDAwMAoraGV4YWdvbi1taW5pdm0tc204OTc1LW5zcDog
bWluaXZtX2xvYWRfYWRkciA9IDB4OWI5MDAwMDAKKyQoaGV4YWdvbl9taW5pdm0pOiBoZXhhZ29u
LW1pbml2bS0lOgorCSQoTUFLRSkgLUMgaGV4YWdvbk1WTSBtaW5pdm0gXAorCQkkKGlmICQobWlu
aXZtX2xvYWRfYWRkciksTUlOSVZNX0xPQURfQUREUj0kKG1pbml2bV9sb2FkX2FkZHIpKQorCWNw
IGhleGFnb25NVk0vdGFyZ2V0L2hleGFnb24tdW5rbm93bi1ub25lLWVsZi9yZWxlYXNlL21pbml2
bSBcCisJCS4uL3BjLWJpb3MvaGV4YWdvbl9taW5pdm1fJChzdWJzdCAtLF8sJCopCisJY2htb2Qg
LXggLi4vcGMtYmlvcy9oZXhhZ29uX21pbml2bV8kKHN1YnN0IC0sXywkKikKKwogLlBIT05ZOiBo
ZXhhZ29uLXFjczY0OTAtY2RzcCBoZXhhZ29uLXNtODk3NS1uc3AgXAogCWhleGFnb24tc2E4Nzc1
cC1jZHNwIGhleGFnb24tc2M4NDgweHAtbnNwMCBoZXhhZ29uLXNhODc5N3AtbnNwMCBcCiAJJCho
ZXhhZ29uX2gyX2Jvb3RlcnMpICQoaGV4YWdvbl9oMl9sb2FkbGludXgpCmRpZmYgLS1naXQgYS9y
b21zL2hleGFnb25NVk0gYi9yb21zL2hleGFnb25NVk0KbmV3IGZpbGUgbW9kZSAxNjAwMDAKaW5k
ZXggMDAwMDAwMDAwMDAuLmU3MWMxNDk3M2U5Ci0tLSAvZGV2L251bGwKKysrIGIvcm9tcy9oZXhh
Z29uTVZNCkBAIC0wLDAgKzEgQEAKK1N1YnByb2plY3QgY29tbWl0IGU3MWMxNDk3M2U5ZmU5ZTM2
MjM4YjI3YTY3OTRkZjRlMDcwMTc1MWEKLS0gCjIuMzQuMQoK

