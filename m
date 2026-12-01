Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C40606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 21:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnVFZ8Oy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rs1uommu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYVhA-0005m8-52; Tue, 01 Dec 2026 16:47:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYVh3-0005jb-SD
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 16:47:22 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYVh2-0005g2-4o
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 16:47:21 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1JciFF2727198
 for <qemu-devel@nongnu.org>; Tue, 1 Dec 2026 21:47:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=EbuK8HU7KfXCFHUP1d6WIB
 6iFLFWr4OG+5pEx5l8oq0=; b=cnVFZ8OyEYD1HzsHdBi49Y98LgPqGi8Yjiw+kr
 9Pi2XEnxpfsZ4LYEciz3Lm+LRRVHEzdQFwPfEEXN/TWBohdMkG+E+C6jl0c4TPpn
 gGHJOGleovy7uNJ1gV2DpnRbWLco3avA42tDmrpC0XuIr4jt5mQDr9NhnipG3Zjh
 NYMLuiRUboK9anN4FHQPh+SNrTWs+EJW0yOOK7VFKOLn3vynlndxbAko88st2p4z
 Cgm1yxdQP3g1YELo2xC6gvEpuu6HzrTNOJwIWKmck+MvesTg+lxjp2tcUQEnkE4Y
 nBgg5I3gZ6cfMVSrdZLseBzBVxd6EYU+MTmtKe4fEylVV/0Q==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k08ctx-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 21:47:18 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b53bfc9534so5529500c88.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 13:47:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796161638; x=1796766438; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=EbuK8HU7KfXCFHUP1d6WIB6iFLFWr4OG+5pEx5l8oq0=;
 b=Rs1uommuGYvqvnepRx9NxILiWNKa9vvxcOBmQita1Eq1ijgF3tmMTkcTdNSH/j0bAW
 pBS4o0C0msbcTqbMfV26gPLTBJeh9hS99JO6cteviW57Fytvn9GPThSiQGPlDkGiztdV
 FaSKXUPr3CeVhtqDfP6xcX713nKjqtx3rlHOb3M3SMurDp/aFfYttnzr44yF0Isdba6o
 d+yl607ogCsmFhYnwYAU5FIF+eFDtXZcYEGUQyrU4HxSZcwF1Ycja54Ynf6hmwyTcbl3
 HOYzip0tBv+jhM7afXckCMEGPP58ILC6nbbAFWvu9cMIaMBE42+Ki0UJIMP3GVmSkZ5B
 UPWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796161638; x=1796766438;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=EbuK8HU7KfXCFHUP1d6WIB6iFLFWr4OG+5pEx5l8oq0=;
 b=uoBiV+AZ/gG9XDLAQk0CYOxNAlKm4bNDeqtVotXMDbPi1wgUehxB0JFhque5dlNrGe
 IwFji7r5ZM0yNGT9ftuNZyjVus096DNgAJoAX5Zh9q8M3zqK24VskFqxvM0p6NayV0OI
 eMcHdgJYGqbfpjezGhwqPkBpunpbI9q6Vvlpui0roJcUJW1cauanPTm06FUvhO6DfEvF
 SxiFpT7kVUYX/W2x2DDZ/vJgQRZdnm/DMbl289nakNb0J2iD9QNtM7v3gjROIaJH3MG6
 TRokE3uH8VSSye0gQaWXLidkaLoRSlDpVLpIXwX26mwpo8JeV9yVl944w8ox6Pr4gk7e
 RJrg==
X-Gm-Message-State: APuU4Z8MzJO17OH2hCpRLLE/CZfdLI+l/Xxza6/Jv8aloX8e39F5LR1j
 m9h6mfSy1Prh2DoD/aFz0Q7UAa2UJB4ly9pUnRqsB7qyptGBWTkLQjXGfkU+Gy3iNyij4+neNSJ
 fa9zK1/FDDPIxcLEsQ3eUxOL4w8XaZ56CiFlN4AwYHCgae4qqSUOi9Wcnzx/jhVx62A==
X-Gm-Gg: AZFdTZePvE+PaITbGGNC6/k2LTRhuWO/wGk3UhiX39Fil2CIfhPQ0QPoHYWjIyS52kz
 VOQUxybVjjZ76OWW8GuVXJWmMXpxQoxf3Ty+lqtVukHvATyO5SHZI1O1e7bmPTyPkoXEpVdniWN
 ahqYhxQVMVCod3JmOi+6pJeElV0bTgbWbxZjrFgpWyQmwNYj2A5XUkXUsGOoN6d0TpTi8Bijua7
 Cxqac4M6iHOyFYwwJV3thTpF1EBOv2iTbQv7ZELXy+jnSBBVF8ZR+27r5qgilpzTrklasudaaBo
 xZzibzxnNOYSUC2h3t53m4W0SRaMd4VyLNJPw14m8vjlFaozsbxC+MpKfB/ce4mrECVlk4xhECq
 D7wrTNUHQBs2PO6WFQhHDumyp/8xI+l03VYRkzKSpH8tzlYVESj67RKE2/Lh63P3M8L0aPBE+FP
 SE2Qy7gjAOq2zq0L/cwUEG
X-Received: by 2002:a05:701b:455b:10b0:1b3:b833:6565 with SMTP id
 a92af1059eb24-1b5568a1550mr32599435c88.20.1796161637769; 
 Tue, 01 Dec 2026 13:47:17 -0800 (PST)
X-Received: by 2002:a05:701b:455b:10b0:1b3:b833:6565 with SMTP id
 a92af1059eb24-1b5568a1550mr32599413c88.20.1796161637193; 
 Tue, 01 Dec 2026 13:47:17 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55684c85fsm137781832c88.14.2026.12.01.13.47.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 13:47:16 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>
Subject: [PATCH for-12.0 0/6] Hexagon: add minivm bios
Date: Tue,  1 Dec 2026 13:47:09 -0800
Message-Id: <20261201214715.3042464-1-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4NiBTYWx0ZWRfX4lJTJWxTbOpi
 w9D+IErFeyAlKJcV6wt96TIdH6z67tywpigPLHsV3Bcyd0ulW9YNu4rUoOpuu6L67TBA0tc6Wo8
 uC6jR45cFi8kS+WmMPs2OaIJTQtFSx3a5ECJAnidTkd7c0p0fOQl5aWMgMBjH2W6oAGyWo15vf9
 1jye+l1dDoFUutufnux75iH++xb32r/vzPCEEaV36MScndYgTFE53kDmMc6s72s+9tv2sRrX77b
 53nuEf5oJL8LiK9m03S7o5CH7PLku6zkQJRNnwA0NulDf/7I2bXDB6U+gisBxVeg7PFRLSaGfJy
 I4kAdG8qbQIOs0yfb86VnGu/wn3vCrBuqB0Lq8U0UVLvy5LD/fNY91Boz5ZU5myArTKac6j9asd
 ez9MPCVH3poJaatnl4IIfI72jVz+yvE6vOSGlYhEWPg7UF+9+YqnzomcXXm+mCWjM11NUaFLLTU
 YKH3AdlXzr+amspTjHQ==
X-Proofpoint-GUID: 9Qu1eVvh1ZElFI1Rm4RxJTnPjW8fCNDK
X-Proofpoint-ORIG-GUID: 9Qu1eVvh1ZElFI1Rm4RxJTnPjW8fCNDK
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0f4066 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=6uvAgEgKfnowXaPcXqwA:9 a=QEXdDO2ut3YA:10 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4NiBTYWx0ZWRfX3+9UPrVtsRD8
 8yEqsk8BSKVTZgRXkWzkYth8K6o0kOhUPtCxjhTerQIvgFPG1oofVwkr9/h1y9LuffwdC+dvEuA
 a84+GxflCdn1jqe0pVN76U06RS2pogU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010086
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

bWluaXZtIGlzIGFub3RoZXIgYm9vdGxvYWRlci9WTU0gdGhhdCBpbXBsZW1lbnRzIHRoZSBIZXhh
Z29uIFZNIGludGVyZmFjZSwKbGlrZSBoMi4KCkJyaWFuIENhaW4gKDYpOgogIHJvbXM6IGFkZCBo
ZXhhZ29uTVZNIHN1Ym1vZHVsZSBhbmQgbWluaXZtIGJ1aWxkCiAgcGMtYmlvczogYWRkIHByZWJ1
aWx0IG1pbml2bSBiaW5hcmllcwogIHBjLWJpb3M6IGluc3RhbGwgYW5kIGRvY3VtZW50IHRoZSBt
aW5pdm0gZmlybXdhcmUKICB0YXJnZXQvaGV4YWdvbjogZG9uJ3Qgc3BpbiBvbiBhIHBlbmRpbmcg
aW50ZXJydXB0IHdoaWxlIGluIEVYIHN0YXRlCiAgdGVzdHMvZnVuY3Rpb25hbDogYm9vdCBMaW51
eCBvbiBxY3M2NDkwLWNkc3AgdW5kZXIgbWluaXZtCiAgZG9jczogdXBkYXRlIGRvY3MgdG8gcmVm
ZXIgdG8gbWluaXZtCgogTUFJTlRBSU5FUlMgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIHwgICAxICsKIGRvY3Mvc3lzdGVtL2hleGFnb24vY2RzcC5yc3QgICAgICAgICAgICAgICAg
ICB8ICAgOSArLS0KIGRvY3Mvc3lzdGVtL2hleGFnb24vb3BlcmF0aW5nLXN5c3RlbXMucnN0ICAg
ICB8ICAyMyArKysrKy0tCiB0YXJnZXQvaGV4YWdvbi9oZXhfaW50ZXJydXB0cy5jICAgICAgICAg
ICAgICAgfCAgMjMgKysrKy0tLQogLmdpdG1vZHVsZXMgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIHwgICAzICsKIHBjLWJpb3MvUkVBRE1FICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICB8ICAgNCArKwogcGMtYmlvcy9oZXhhZ29uLW1pbml2bS1saWNlbnNlLnR4dCAgICAg
ICAgICAgIHwgIDMwICsrKysrKysrKysKIHBjLWJpb3MvaGV4YWdvbl9taW5pdm1fcWNzNjQ5MF9j
ZHNwICAgICAgICAgICB8IEJpbiAwIC0+IDEzNzQxMiBieXRlcwogcGMtYmlvcy9oZXhhZ29uX21p
bml2bV9zYTg3NzVwX2Nkc3AgICAgICAgICAgIHwgQmluIDAgLT4gMTM3NDEyIGJ5dGVzCiBwYy1i
aW9zL2hleGFnb25fbWluaXZtX3NhODc5N3BfbnNwMCAgICAgICAgICAgfCBCaW4gMCAtPiAxMzc0
MTIgYnl0ZXMKIHBjLWJpb3MvaGV4YWdvbl9taW5pdm1fc2M4NDgweHBfbnNwMCAgICAgICAgICB8
IEJpbiAwIC0+IDEzNzQxMiBieXRlcwogcGMtYmlvcy9oZXhhZ29uX21pbml2bV9zaW0gICAgICAg
ICAgICAgICAgICAgIHwgQmluIDAgLT4gMTM3NDEyIGJ5dGVzCiBwYy1iaW9zL2hleGFnb25fbWlu
aXZtX3NtODk3NV9uc3AgICAgICAgICAgICAgfCBCaW4gMCAtPiAxMzc0MTIgYnl0ZXMKIHBjLWJp
b3MvbWVzb24uYnVpbGQgICAgICAgICAgICAgICAgICAgICAgICAgICB8ICAgNyArKysKIHJvbXMv
TWFrZWZpbGUgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB8ICAyNCArKysrKysrKwog
cm9tcy9oZXhhZ29uTVZNICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgICAxICsKIHRl
c3RzL2Z1bmN0aW9uYWwvaGV4YWdvbi9tZXNvbi5idWlsZCAgICAgICAgICB8ICAgMiArCiB0ZXN0
cy9mdW5jdGlvbmFsL2hleGFnb24vdGVzdF9taW5pdm1fbGludXgucHkgfCAgNTYgKysrKysrKysr
KysrKysrKysrCiAxOCBmaWxlcyBjaGFuZ2VkLCAxNjMgaW5zZXJ0aW9ucygrKSwgMjAgZGVsZXRp
b25zKC0pCiBjcmVhdGUgbW9kZSAxMDA2NDQgcGMtYmlvcy9oZXhhZ29uLW1pbml2bS1saWNlbnNl
LnR4dAogY3JlYXRlIG1vZGUgMTAwNjQ0IHBjLWJpb3MvaGV4YWdvbl9taW5pdm1fcWNzNjQ5MF9j
ZHNwCiBjcmVhdGUgbW9kZSAxMDA2NDQgcGMtYmlvcy9oZXhhZ29uX21pbml2bV9zYTg3NzVwX2Nk
c3AKIGNyZWF0ZSBtb2RlIDEwMDY0NCBwYy1iaW9zL2hleGFnb25fbWluaXZtX3NhODc5N3BfbnNw
MAogY3JlYXRlIG1vZGUgMTAwNjQ0IHBjLWJpb3MvaGV4YWdvbl9taW5pdm1fc2M4NDgweHBfbnNw
MAogY3JlYXRlIG1vZGUgMTAwNjQ0IHBjLWJpb3MvaGV4YWdvbl9taW5pdm1fc2ltCiBjcmVhdGUg
bW9kZSAxMDA2NDQgcGMtYmlvcy9oZXhhZ29uX21pbml2bV9zbTg5NzVfbnNwCiBjcmVhdGUgbW9k
ZSAxNjAwMDAgcm9tcy9oZXhhZ29uTVZNCiBjcmVhdGUgbW9kZSAxMDA3NTUgdGVzdHMvZnVuY3Rp
b25hbC9oZXhhZ29uL3Rlc3RfbWluaXZtX2xpbnV4LnB5CgotLSAKMi4zNC4xCgo=

